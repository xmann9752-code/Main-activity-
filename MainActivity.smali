.class public Lcom/buttontrickff/botaotrick/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.java"

# interfaces
.implements Lcom/applovin/mediation/MaxAdListener;


# static fields
.field private static final BG_ENABLED_KEY:Ljava/lang/String; = "bgEnabled"

.field private static final BG_OPACITY_KEY:Ljava/lang/String; = "bgOpacity"

.field private static final COLOR_KEY:Ljava/lang/String; = "color"

.field private static final FIRST_OPEN_KEY:Ljava/lang/String; = "opened"

.field private static final OPACITY_KEY:Ljava/lang/String; = "opacity"

.field private static final OVERLAY_PERMISSION_REQUEST_CODE:I = 0x4d2

.field private static final POSITION_X_KEY:Ljava/lang/String; = "positionX"

.field private static final POSITION_Y_KEY:Ljava/lang/String; = "positionY"

.field private static final PREF_NAME:Ljava/lang/String; = "MyPrefs"

.field private static final SIZE_KEY:Ljava/lang/String; = "size"


# instance fields
.field private adView:Lcom/applovin/mediation/ads/MaxAdView;

.field adsDialog:Landroid/app/ProgressDialog;

.field private bgActive:Z

.field private btnTrickView:Landroid/view/View;

.field private buttonParams:Landroid/view/WindowManager$LayoutParams;

.field private colorBtn:Landroid/widget/LinearLayout;

.field private displayTrickEnabled:Z

.field private fpsWindowManager:Landroid/view/WindowManager;

.field private imageThumb:Landroid/widget/ImageView;

.field private imgSize:I

.field private imgTrick:Landroid/widget/ImageView;

.field private imgTrickBg:Landroid/widget/ImageView;

.field private initialBtnX:I

.field private initialBtnY:I

.field private initialTouchBtnX:F

.field private initialTouchBtnY:F

.field private initialTouchX:F

.field private initialTouchY:F

.field private initialX:I

.field private initialY:I

.field private interstitialAd:Lcom/applovin/mediation/ads/MaxInterstitialAd;

.field private opened:Z

.field private overlayButton:Landroid/widget/ImageButton;

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private passClicksThroughOverlay:Z

.field private retryAttempt:I

.field private saveButton:Landroid/widget/LinearLayout;

.field private seekBarBgOpacity:Landroid/widget/SeekBar;

.field private seekBarOpacity:Landroid/widget/SeekBar;

.field private seekBarSize:Landroid/widget/SeekBar;

.field private sharedPreferences:Landroid/content/SharedPreferences;

.field private switchDisplayBg:Landroidx/appcompat/widget/SwitchCompat;

.field private switchDisplayTrick:Landroidx/appcompat/widget/SwitchCompat;

.field private switchVl:Landroidx/appcompat/widget/SwitchCompat;

.field private switchVll:Landroidx/appcompat/widget/SwitchCompat;

.field private trickBtnWindowManager:Landroid/view/WindowManager;


# direct methods
.method public static synthetic $r8$lambda$s8BRrNfCoRBt9YnKN3Y2m46DW-8(Lcom/buttontrickff/botaotrick/MainActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/buttontrickff/botaotrick/MainActivity;->changeOverlayColor(I)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 51
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 69
    iput-boolean v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->passClicksThroughOverlay:Z

    .line 70
    iput-boolean v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->displayTrickEnabled:Z

    return-void
.end method

.method private LoadBannerAd()V
    .registers 6

    .line 539
    new-instance v0, Lcom/applovin/mediation/ads/MaxAdView;

    const v1, 0x7f130056

    invoke-virtual {p0, v1}, Lcom/buttontrickff/botaotrick/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/applovin/mediation/ads/MaxAdView;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adView:Lcom/applovin/mediation/ads/MaxAdView;

    .line 540
    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$4;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$4;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/applovin/mediation/ads/MaxAdView;->setListener(Lcom/applovin/mediation/MaxAdViewAdListener;)V

    .line 584
    invoke-virtual {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07007d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 585
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adView:Lcom/applovin/mediation/ads/MaxAdView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/16 v4, 0x50

    invoke-direct {v2, v3, v0, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2}, Lcom/applovin/mediation/ads/MaxAdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 586
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adView:Lcom/applovin/mediation/ads/MaxAdView;

    const v1, 0x7f0602a0

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/applovin/mediation/ads/MaxAdView;->setBackgroundColor(I)V

    const v0, 0x7f0a0048

    .line 588
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 589
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adView:Lcom/applovin/mediation/ads/MaxAdView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 590
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adView:Lcom/applovin/mediation/ads/MaxAdView;

    invoke-virtual {v0}, Lcom/applovin/mediation/ads/MaxAdView;->loadAd()V

    return-void
.end method

.method static synthetic access$000(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/widget/ImageView;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/widget/SeekBar;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarSize:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/buttontrickff/botaotrick/MainActivity;)F
    .registers 1

    .line 51
    iget p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialTouchY:F

    return p0
.end method

.method static synthetic access$1002(Lcom/buttontrickff/botaotrick/MainActivity;F)F
    .registers 2

    .line 51
    iput p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialTouchY:F

    return p1
.end method

.method static synthetic access$1100(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/view/View;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/view/WindowManager;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->fpsWindowManager:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/buttontrickff/botaotrick/MainActivity;)I
    .registers 1

    .line 51
    iget p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialBtnX:I

    return p0
.end method

.method static synthetic access$1302(Lcom/buttontrickff/botaotrick/MainActivity;I)I
    .registers 2

    .line 51
    iput p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialBtnX:I

    return p1
.end method

.method static synthetic access$1400(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/view/WindowManager$LayoutParams;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->buttonParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/buttontrickff/botaotrick/MainActivity;)I
    .registers 1

    .line 51
    iget p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialBtnY:I

    return p0
.end method

.method static synthetic access$1502(Lcom/buttontrickff/botaotrick/MainActivity;I)I
    .registers 2

    .line 51
    iput p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialBtnY:I

    return p1
.end method

.method static synthetic access$1600(Lcom/buttontrickff/botaotrick/MainActivity;)F
    .registers 1

    .line 51
    iget p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialTouchBtnX:F

    return p0
.end method

.method static synthetic access$1602(Lcom/buttontrickff/botaotrick/MainActivity;F)F
    .registers 2

    .line 51
    iput p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialTouchBtnX:F

    return p1
.end method

.method static synthetic access$1700(Lcom/buttontrickff/botaotrick/MainActivity;)F
    .registers 1

    .line 51
    iget p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialTouchBtnY:F

    return p0
.end method

.method static synthetic access$1702(Lcom/buttontrickff/botaotrick/MainActivity;F)F
    .registers 2

    .line 51
    iput p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialTouchBtnY:F

    return p1
.end method

.method static synthetic access$1800(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/widget/ImageButton;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->overlayButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/view/WindowManager;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->trickBtnWindowManager:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$200(Lcom/buttontrickff/botaotrick/MainActivity;I)V
    .registers 2

    .line 51
    invoke-direct {p0, p1}, Lcom/buttontrickff/botaotrick/MainActivity;->updateButtonTrickSize(I)V

    return-void
.end method

.method static synthetic access$2000(Lcom/buttontrickff/botaotrick/MainActivity;)V
    .registers 1

    .line 51
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->handleOverlayButtonClick()V

    return-void
.end method

.method static synthetic access$2100(Lcom/buttontrickff/botaotrick/MainActivity;)Lcom/applovin/mediation/ads/MaxAdView;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adView:Lcom/applovin/mediation/ads/MaxAdView;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/buttontrickff/botaotrick/MainActivity;)Lcom/applovin/mediation/ads/MaxInterstitialAd;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->interstitialAd:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/buttontrickff/botaotrick/MainActivity;)V
    .registers 1

    .line 51
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->openPlayStoreForRating()V

    return-void
.end method

.method static synthetic access$300(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/widget/SeekBar;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarOpacity:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$400(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/widget/SeekBar;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$500(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/widget/ImageView;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/buttontrickff/botaotrick/MainActivity;)I
    .registers 1

    .line 51
    iget p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialX:I

    return p0
.end method

.method static synthetic access$602(Lcom/buttontrickff/botaotrick/MainActivity;I)I
    .registers 2

    .line 51
    iput p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialX:I

    return p1
.end method

.method static synthetic access$700(Lcom/buttontrickff/botaotrick/MainActivity;)Landroid/view/WindowManager$LayoutParams;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$800(Lcom/buttontrickff/botaotrick/MainActivity;)I
    .registers 1

    .line 51
    iget p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialY:I

    return p0
.end method

.method static synthetic access$802(Lcom/buttontrickff/botaotrick/MainActivity;I)I
    .registers 2

    .line 51
    iput p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialY:I

    return p1
.end method

.method static synthetic access$900(Lcom/buttontrickff/botaotrick/MainActivity;)F
    .registers 1

    .line 51
    iget p0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialTouchX:F

    return p0
.end method

.method static synthetic access$902(Lcom/buttontrickff/botaotrick/MainActivity;F)F
    .registers 2

    .line 51
    iput p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->initialTouchX:F

    return p1
.end method

.method private changeOverlayColor(I)V
    .registers 5

    .line 404
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    if-eqz v0, :cond_31

    .line 405
    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 406
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imageThumb:Landroid/widget/ImageView;

    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 407
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 408
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "color"

    .line 409
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 410
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_31
    return-void
.end method

.method private createSeekBarChangeListener()Landroid/widget/SeekBar$OnSeekBarChangeListener;
    .registers 2

    .line 184
    new-instance v0, Lcom/buttontrickff/botaotrick/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/buttontrickff/botaotrick/MainActivity$1;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    return-object v0
.end method

.method private disableSeekBar()V
    .registers 3

    .line 368
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarSize:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 369
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarOpacity:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 370
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 371
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayBg:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setEnabled(Z)V

    .line 372
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchVl:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setEnabled(Z)V

    .line 373
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchVll:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setEnabled(Z)V

    return-void
.end method

.method private enableSeekBar()V
    .registers 4

    .line 349
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarSize:Landroid/widget/SeekBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 350
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarOpacity:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 351
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayBg:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setEnabled(Z)V

    .line 352
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchVl:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setEnabled(Z)V

    .line 353
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchVll:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setEnabled(Z)V

    .line 355
    iget-boolean v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->bgActive:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_2f

    .line 356
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 357
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayBg:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 358
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_40

    .line 360
    :cond_2f
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 361
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayBg:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 362
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_40
    return-void
.end method

.method private handleOverlayButtonClick()V
    .registers 4

    .line 277
    iget-boolean v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->passClicksThroughOverlay:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->passClicksThroughOverlay:Z

    if-eqz v0, :cond_19

    .line 280
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 281
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->overlayButton:Landroid/widget/ImageButton;

    const v1, 0x7f080144

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_29

    .line 284
    :cond_19
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 285
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->overlayButton:Landroid/widget/ImageButton;

    const v1, 0x7f080145

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 287
    :goto_29
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->fpsWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->trickBtnWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->overlayButton:Landroid/widget/ImageButton;

    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->buttonParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private hasOverlayPermission()Z
    .registers 3

    .line 489
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_b

    .line 490
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    return v0

    :cond_b
    const/4 v0, 0x1

    return v0
.end method

.method private initializeFpsView()V
    .registers 8

    .line 208
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d002f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    .line 209
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x2

    const/16 v4, 0x7f6

    const/16 v5, 0x8

    const/4 v6, -0x3

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x11

    .line 215
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 216
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    const v1, 0x7f0a027d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    .line 217
    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 218
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 220
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    const v1, 0x7f0a027c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    .line 221
    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 222
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 224
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    add-int/lit8 v0, v0, 0x5

    int-to-float v0, v0

    .line 225
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    const/high16 v2, 0x42c80000  # 100.0f

    div-float/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 227
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->fpsWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->setBtnTrickTouchListener()V

    return-void
.end method

.method private initializeViews()V
    .registers 3

    const v0, 0x7f0a0247

    .line 104
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/SwitchCompat;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayTrick:Landroidx/appcompat/widget/SwitchCompat;

    const v0, 0x7f0a0246

    .line 105
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/SwitchCompat;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayBg:Landroidx/appcompat/widget/SwitchCompat;

    const v0, 0x7f0a0248

    .line 106
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/SwitchCompat;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchVl:Landroidx/appcompat/widget/SwitchCompat;

    const v0, 0x7f0a0249

    .line 107
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/SwitchCompat;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchVll:Landroidx/appcompat/widget/SwitchCompat;

    const v0, 0x7f0a0215

    .line 108
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarSize:Landroid/widget/SeekBar;

    const/16 v1, 0x32

    .line 109
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    const v0, 0x7f0a0214

    .line 110
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarOpacity:Landroid/widget/SeekBar;

    const/16 v1, 0x64

    .line 111
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    const v0, 0x7f0a0213

    .line 112
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    const/16 v1, 0x20

    .line 113
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    const v0, 0x7f0a00ca

    .line 114
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->colorBtn:Landroid/widget/LinearLayout;

    const v0, 0x7f0a01f0

    .line 115
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->saveButton:Landroid/widget/LinearLayout;

    const-string v0, "MyPrefs"

    const/4 v1, 0x0

    .line 116
    invoke-virtual {p0, v0, v1}, Lcom/buttontrickff/botaotrick/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    const v0, 0x7f0a00d6

    .line 117
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imageThumb:Landroid/widget/ImageView;

    .line 118
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->disableSeekBar()V

    const-string/jumbo v0, "window"

    .line 119
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->fpsWindowManager:Landroid/view/WindowManager;

    return-void
.end method

.method static synthetic lambda$showColorSelectionDialog$5(Landroid/content/DialogInterface;I)V
    .registers 2

    .line 395
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private loadSavedSettings()V
    .registers 11

    .line 433
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v1, "opacity"

    const/high16 v2, 0x3f800000  # 1.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 434
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v3, "bgOpacity"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    .line 435
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v3, "size"

    const/16 v4, 0x78

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    .line 436
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v3, "positionX"

    const/4 v5, 0x0

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 437
    iget-object v3, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v6, "positionY"

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 438
    iget-object v6, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v7, "opened"

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, p0, Lcom/buttontrickff/botaotrick/MainActivity;->opened:Z

    .line 439
    iget-object v6, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v7, "bgEnabled"

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, p0, Lcom/buttontrickff/botaotrick/MainActivity;->bgActive:Z

    .line 440
    iget-object v6, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v7, "color"

    const v8, 0x7f0602bc

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 442
    iget-object v7, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    if-eqz v7, :cond_13b

    .line 443
    invoke-virtual {v7, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 444
    iget-object v7, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    invoke-static {p0, v6}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v8

    sget-object v9, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v7, v8, v9}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 445
    iget-object v7, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imageThumb:Landroid/widget/ImageView;

    invoke-static {p0, v6}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v8

    sget-object v9, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v7, v8, v9}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 446
    iget-object v7, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-static {p0, v6}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v7, v6, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 447
    iget-object v6, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 448
    iget-object v6, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    iput v2, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 449
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 451
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->fpsWindowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    iget-object v6, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v2, v3, v6}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    iget-boolean v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->bgActive:Z

    if-eqz v2, :cond_a1

    .line 454
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 455
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 456
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayBg:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    goto :goto_b2

    .line 458
    :cond_a1
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 459
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayBg:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v2, v5}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 460
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    invoke-virtual {v2, v5}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 462
    :goto_b2
    iget-boolean v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->opened:Z

    const/high16 v3, 0x42c80000  # 100.0f

    if-nez v2, :cond_f8

    .line 463
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarSize:Landroid/widget/SeekBar;

    const/16 v1, 0x32

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 464
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarOpacity:Landroid/widget/SeekBar;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    const/16 v0, 0x172

    .line 466
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 467
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 468
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 469
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 470
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    int-to-float v1, v1

    .line 471
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    div-float/2addr v1, v3

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 472
    iput v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    goto :goto_13b

    .line 474
    :cond_f8
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v5, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v5, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 475
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v5, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v5, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 476
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v5, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v5, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 477
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v5, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v5, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 478
    iget v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    sub-int/2addr v2, v4

    div-int/lit8 v2, v2, 0x5

    .line 479
    iget-object v4, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarSize:Landroid/widget/SeekBar;

    invoke-virtual {v4, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    mul-float/2addr v0, v3

    float-to-int v0, v0

    .line 481
    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarOpacity:Landroid/widget/SeekBar;

    invoke-virtual {v2, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    mul-float/2addr v1, v3

    const/high16 v0, 0x40a00000  # 5.0f

    sub-float/2addr v1, v0

    float-to-int v0, v1

    .line 483
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_13b
    :goto_13b
    return-void
.end method

.method private openPlayStoreForRating()V
    .registers 4

    .line 705
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "market://details?id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 706
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 708
    :try_start_22
    invoke-static {p0, v1}, Lcom/buttontrickff/botaotrick/MainActivity;->safedk_MainActivity_startActivity_4847337880ba113c395b13dc91f5756d(Lcom/buttontrickff/botaotrick/MainActivity;Landroid/content/Intent;)V
    :try_end_25
    .catch Landroid/content/ActivityNotFoundException; {:try_start_22 .. :try_end_25} :catch_26

    goto :goto_49

    .line 711
    :catch_26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://play.google.com/store/apps/details?id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 712
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 713
    invoke-static {p0, v1}, Lcom/buttontrickff/botaotrick/MainActivity;->safedk_MainActivity_startActivity_4847337880ba113c395b13dc91f5756d(Lcom/buttontrickff/botaotrick/MainActivity;Landroid/content/Intent;)V

    :goto_49
    return-void
.end method

.method private removeTrickBtn()V
    .registers 3

    .line 261
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->overlayButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_9

    .line 262
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->trickBtnWindowManager:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    :cond_9
    return-void
.end method

.method private removeTrickView()V
    .registers 3

    .line 253
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    if-eqz v0, :cond_f

    .line 254
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->fpsWindowManager:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 255
    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    .line 256
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->disableSeekBar()V

    :cond_f
    return-void
.end method

.method private requestOverlayPermission()V
    .registers 4

    .line 497
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 498
    invoke-virtual {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/16 v1, 0x4d2

    .line 499
    invoke-static {p0, v0, v1}, Lcom/buttontrickff/botaotrick/MainActivity;->safedk_MainActivity_startActivityForResult_7ae7f952c614473528515b799cb11273(Lcom/buttontrickff/botaotrick/MainActivity;Landroid/content/Intent;I)V

    return-void
.end method

.method public static safedk_MainActivity_startActivityForResult_7ae7f952c614473528515b799cb11273(Lcom/buttontrickff/botaotrick/MainActivity;Landroid/content/Intent;I)V
    .registers 4
    .param p0, "p0"  # Lcom/buttontrickff/botaotrick/MainActivity;
    .param p1, "p1"  # Landroid/content/Intent;
    .param p2, "p2"  # I

    const-string v0, "SafeDK-Special|SafeDK: Call> Lcom/buttontrickff/botaotrick/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    if-nez p1, :cond_8

    return-void

    :cond_8
    invoke-virtual {p0, p1, p2}, Lcom/buttontrickff/botaotrick/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public static safedk_MainActivity_startActivity_4847337880ba113c395b13dc91f5756d(Lcom/buttontrickff/botaotrick/MainActivity;Landroid/content/Intent;)V
    .registers 3
    .param p0, "p0"  # Lcom/buttontrickff/botaotrick/MainActivity;
    .param p1, "p1"  # Landroid/content/Intent;

    const-string v0, "SafeDK-Special|SafeDK: Call> Lcom/buttontrickff/botaotrick/MainActivity;->startActivity(Landroid/content/Intent;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    if-nez p1, :cond_8

    return-void

    :cond_8
    invoke-virtual {p0, p1}, Lcom/buttontrickff/botaotrick/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private saveSettings()V
    .registers 4

    .line 417
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    if-eqz v0, :cond_55

    .line 418
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 419
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getAlpha()F

    move-result v1

    const-string v2, "opacity"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 420
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getAlpha()F

    move-result v1

    const-string v2, "bgOpacity"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 421
    iget v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    const-string v2, "size"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 422
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    const-string v2, "positionX"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 423
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string v2, "positionY"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 424
    iget-boolean v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->bgActive:Z

    const-string v2, "bgEnabled"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const/4 v1, 0x1

    .line 425
    iput-boolean v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->opened:Z

    const-string v2, "opened"

    .line 426
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 427
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    const-string v1, "Configurações salvas"

    .line 428
    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_55
    return-void
.end method

.method private setBtnLockTouchListener()V
    .registers 3

    .line 315
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->overlayButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$3;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$3;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private setBtnTrickTouchListener()V
    .registers 3

    .line 293
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$2;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private setupListeners()V
    .registers 3

    .line 123
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayTrick:Landroidx/appcompat/widget/SwitchCompat;

    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 147
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayBg:Landroidx/appcompat/widget/SwitchCompat;

    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 163
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarSize:Landroid/widget/SeekBar;

    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->createSeekBarChangeListener()Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 164
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarOpacity:Landroid/widget/SeekBar;

    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->createSeekBarChangeListener()Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 165
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->createSeekBarChangeListener()Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 167
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->colorBtn:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->saveButton:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showColorSelectionDialog()V
    .registers 9

    .line 376
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Selecionar Cor"

    .line 377
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/16 v1, 0xc

    new-array v2, v1, [I

    .line 379
    fill-array-data v2, :array_5a

    .line 382
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    move v5, v4

    :goto_18
    if-ge v5, v1, :cond_27

    .line 383
    aget v6, v2, v5

    .line 384
    new-instance v7, Lcom/buttontrickff/botaotrick/ColorItem;

    invoke-direct {v7, v6}, Lcom/buttontrickff/botaotrick/ColorItem;-><init>(I)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_18

    .line 387
    :cond_27
    new-instance v1, Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {v1, p0}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    .line 388
    new-instance v2, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v5, 0x3

    invoke-direct {v2, p0, v5}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 389
    new-instance v2, Lcom/buttontrickff/botaotrick/ColorItemAdapter;

    new-instance v5, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v5, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    invoke-direct {v2, v3, v5}, Lcom/buttontrickff/botaotrick/ColorItemAdapter;-><init>(Ljava/util/List;Lcom/buttontrickff/botaotrick/ColorItemAdapter$OnColorItemClickListener;)V

    .line 390
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 393
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 395
    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda9;-><init>()V

    const-string v2, "Selecionar"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 397
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 399
    invoke-virtual {v0, v4}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 400
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void

    :array_5a
    .array-data 4
        0x7f060050
        0x7f060054
        0x7f060055
        0x7f060056
        0x7f060057
        0x7f060058
        0x7f060059
        0x7f06005a
        0x7f06005b
        0x7f060051
        0x7f060052
        0x7f060053
    .end array-data
.end method

.method private showOverlayPermissionAlert()V
    .registers 4

    .line 516
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Permissão de sobreposição necessária"

    .line 517
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "Este aplicativo requer permissão de sobreposição para funcionar corretamente. Por favor, conceda a permissão na próxima tela."

    .line 518
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 519
    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    const-string v2, "Permitir"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 524
    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    const-string v2, "Cancelar"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 529
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 530
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private showRateUs()V
    .registers 6

    .line 660
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 661
    invoke-virtual {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d0043

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 662
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 663
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    const/4 v2, 0x0

    .line 664
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 665
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    const v2, 0x7f0a00b4

    .line 667
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    const v3, 0x7f0a00b6

    .line 668
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    const v4, 0x7f0a027e

    .line 670
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 672
    new-instance v4, Lcom/buttontrickff/botaotrick/MainActivity$6;

    invoke-direct {v4, p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity$6;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 680
    new-instance v2, Lcom/buttontrickff/botaotrick/MainActivity$7;

    invoke-direct {v2, p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity$7;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 695
    new-instance v2, Lcom/buttontrickff/botaotrick/MainActivity$8;

    invoke-direct {v2, p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity$8;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showTrickBtn()V
    .registers 9

    .line 232
    new-instance v0, Landroid/widget/ImageButton;

    invoke-direct {v0, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->overlayButton:Landroid/widget/ImageButton;

    .line 233
    iget-boolean v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->passClicksThroughOverlay:Z

    if-eqz v1, :cond_f

    const v1, 0x7f080144

    goto :goto_12

    :cond_f
    const v1, 0x7f080145

    :goto_12
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 234
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->overlayButton:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 235
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x2

    const/16 v5, 0x7f6

    const/16 v6, 0x8

    const/4 v7, -0x3

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->buttonParams:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800033

    .line 241
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 243
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->buttonParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x2d

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 244
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->buttonParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0xa5

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string/jumbo v0, "window"

    .line 246
    invoke-virtual {p0, v0}, Lcom/buttontrickff/botaotrick/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->trickBtnWindowManager:Landroid/view/WindowManager;

    .line 247
    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->overlayButton:Landroid/widget/ImageButton;

    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->buttonParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->overlayButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 249
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->setBtnLockTouchListener()V

    return-void
.end method

.method private updateButtonTrickSize(I)V
    .registers 5

    mul-int/lit8 v0, p1, 0x5

    add-int/lit8 v0, v0, 0x78

    .line 267
    iput v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    .line 268
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 269
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrick:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 270
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 271
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgSize:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 272
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->fpsWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->btnTrickView:Landroid/view/View;

    iget-object v2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarSize:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method


# virtual methods
.method createInterstitialAd()V
    .registers 3

    .line 596
    new-instance v0, Lcom/applovin/mediation/ads/MaxInterstitialAd;

    const v1, 0x7f13005a

    invoke-virtual {p0, v1}, Lcom/buttontrickff/botaotrick/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/applovin/mediation/ads/MaxInterstitialAd;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->interstitialAd:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    .line 597
    invoke-virtual {v0, p0}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->setListener(Lcom/applovin/mediation/MaxAdListener;)V

    .line 600
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->interstitialAd:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    invoke-virtual {v0}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->loadAd()V

    return-void
.end method

.method synthetic lambda$setupListeners$0$com-buttontrickff-botaotrick-MainActivity(Landroid/widget/CompoundButton;Z)V
    .registers 5

    .line 124
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->hasOverlayPermission()Z

    move-result p1

    if-nez p1, :cond_10

    .line 125
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->switchDisplayTrick:Landroidx/appcompat/widget/SwitchCompat;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 126
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->showOverlayPermissionAlert()V

    goto :goto_46

    .line 129
    :cond_10
    iput-boolean p2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->displayTrickEnabled:Z

    if-eqz p2, :cond_3d

    .line 131
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->interstitialAd:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    invoke-virtual {p1}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->isReady()Z

    move-result p1

    if-eqz p1, :cond_30

    .line 132
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adsDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->show()V

    .line 133
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    const-wide/16 v0, 0x5dc

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 135
    :cond_30
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->initializeFpsView()V

    .line 136
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->enableSeekBar()V

    .line 137
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->showTrickBtn()V

    .line 138
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->loadSavedSettings()V

    goto :goto_46

    .line 140
    :cond_3d
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->removeTrickView()V

    .line 141
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->removeTrickBtn()V

    .line 142
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->disableSeekBar()V

    :goto_46
    return-void
.end method

.method synthetic lambda$setupListeners$1$com-buttontrickff-botaotrick-MainActivity(Landroid/widget/CompoundButton;Z)V
    .registers 7

    .line 148
    iget-boolean p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->displayTrickEnabled:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_31

    if-eqz p2, :cond_31

    .line 149
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->interstitialAd:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    invoke-virtual {p1}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->isReady()Z

    move-result p1

    if-eqz p1, :cond_23

    .line 150
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adsDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->show()V

    .line 151
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 153
    :cond_23
    iput-boolean p2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->bgActive:Z

    .line 154
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 155
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    goto :goto_3f

    .line 157
    :cond_31
    iput-boolean v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->bgActive:Z

    .line 158
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->imgTrickBg:Landroid/widget/ImageView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 159
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->seekBarBgOpacity:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setEnabled(Z)V

    :goto_3f
    return-void
.end method

.method synthetic lambda$setupListeners$2$com-buttontrickff-botaotrick-MainActivity(Landroid/view/View;)V
    .registers 5

    .line 168
    iget-boolean p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->displayTrickEnabled:Z

    if-eqz p1, :cond_24

    .line 169
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->showColorSelectionDialog()V

    .line 170
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->interstitialAd:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    invoke-virtual {p1}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->isReady()Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 171
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adsDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->show()V

    .line 172
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/buttontrickff/botaotrick/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2e

    :cond_24
    const/4 p1, 0x0

    const-string v0, "Ative o botão primeiro"

    .line 175
    invoke-static {p0, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_2e
    :goto_2e
    return-void
.end method

.method synthetic lambda$setupListeners$3$com-buttontrickff-botaotrick-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 180
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->saveSettings()V

    return-void
.end method

.method synthetic lambda$showOverlayPermissionAlert$6$com-buttontrickff-botaotrick-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 520
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->requestOverlayPermission()V

    .line 521
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method synthetic lambda$showOverlayPermissionAlert$7$com-buttontrickff-botaotrick-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 525
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 526
    invoke-virtual {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->finish()V

    return-void
.end method

.method synthetic lambda$showTrickBtn$4$com-buttontrickff-botaotrick-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 248
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->handleOverlayButtonClick()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    .line 504
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p2, 0x4d2

    if-ne p1, p2, :cond_18

    .line 506
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->hasOverlayPermission()Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_18

    :cond_e
    const/4 p1, 0x0

    const-string p2, "Overlay permission not granted"

    .line 510
    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_18
    :goto_18
    return-void
.end method

.method public onAdClicked(Lcom/applovin/mediation/MaxAd;)V
    .registers 2

    return-void
.end method

.method public onAdDisplayFailed(Lcom/applovin/mediation/MaxAd;Lcom/applovin/mediation/MaxError;)V
    .registers 3

    .line 635
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->interstitialAd:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    invoke-virtual {p1}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->loadAd()V

    return-void
.end method

.method public onAdDisplayed(Lcom/applovin/mediation/MaxAd;)V
    .registers 2

    return-void
.end method

.method public onAdHidden(Lcom/applovin/mediation/MaxAd;)V
    .registers 2

    .line 650
    iget-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->interstitialAd:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    invoke-virtual {p1}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->loadAd()V

    return-void
.end method

.method public onAdLoadFailed(Ljava/lang/String;Lcom/applovin/mediation/MaxError;)V
    .registers 7

    .line 619
    iget p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->retryAttempt:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->retryAttempt:I

    .line 620
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    iget p2, p0, Lcom/buttontrickff/botaotrick/MainActivity;->retryAttempt:I

    const/4 v0, 0x6

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    int-to-double v0, p2

    const-wide/high16 v2, 0x4000000000000000L  # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    .line 622
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/buttontrickff/botaotrick/MainActivity$5;

    invoke-direct {v1, p0}, Lcom/buttontrickff/botaotrick/MainActivity$5;-><init>(Lcom/buttontrickff/botaotrick/MainActivity;)V

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onAdLoaded(Lcom/applovin/mediation/MaxAd;)V
    .registers 2

    const/4 p1, 0x0

    .line 610
    iput p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->retryAttempt:I

    return-void
.end method

.method public onBackPressed()V
    .registers 1

    .line 656
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->showRateUs()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 93
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d001c

    .line 94
    invoke-virtual {p0, p1}, Lcom/buttontrickff/botaotrick/MainActivity;->setContentView(I)V

    .line 95
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->initializeViews()V

    .line 96
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->setupListeners()V

    .line 97
    new-instance p1, Landroid/app/ProgressDialog;

    invoke-direct {p1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adsDialog:Landroid/app/ProgressDialog;

    const-string v0, "Carregando anúncios"

    .line 98
    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 99
    invoke-direct {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->LoadBannerAd()V

    .line 100
    invoke-virtual {p0}, Lcom/buttontrickff/botaotrick/MainActivity;->createInterstitialAd()V

    return-void
.end method

.method public showAds()V
    .registers 2

    .line 534
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->adsDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 535
    iget-object v0, p0, Lcom/buttontrickff/botaotrick/MainActivity;->interstitialAd:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    invoke-virtual {v0}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->showAd()V

    return-void
.end method
