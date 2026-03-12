From: "Antonio Yang" <yanganto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hime: remove
Date: Thu, 12 Mar 2026 13:32:23 +0000
Message-ID: <499264.patch.4bee2116457b@nixpkgs.nixlore.dev>
In-Reply-To: <499264@nixpkgs.nixlore.dev>
References: <499264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499264/commits/4bee2116457b9cbb1f49606256fe28b98011c9a3
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  3 -
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/i18n/input-method/default.md    | 18 ------
 nixos/modules/i18n/input-method/default.nix   |  2 -
 nixos/modules/i18n/input-method/hime.nix      | 20 -------
 nixos/modules/module-list.nix                 |  1 -
 pkgs/by-name/hi/hime/package.nix              | 60 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 8 files changed, 3 insertions(+), 104 deletions(-)
 delete mode 100644 nixos/modules/i18n/input-method/hime.nix
 delete mode 100644 pkgs/by-name/hi/hime/package.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 47c42a300379..e18af1ce9c2f 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1937,9 +1937,6 @@
   "module-services-input-methods-uim": [
     "index.html#module-services-input-methods-uim"
   ],
-  "module-services-input-methods-hime": [
-    "index.html#module-services-input-methods-hime"
-  ],
   "module-services-input-methods-kime": [
     "index.html#module-services-input-methods-kime"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4f64702bfee1..e0b4db29dd92 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -338,6 +338,8 @@
 
 - `strongSwan` has been updated to 6.1.0, which defaults to only accepts IKEv2 connections as responder.
 
+- `hime` has been removed, please consider `fcitx5` with input method modules, for examples: `fcitx5-array` or `fcitx5-anthy`.
+
 - `wivrn` has dropped support for PulseAudio in 26.9. WiVRn now only supports audio through PipeWire.
 
 - `programs.envision` has been removed because the `envision` package was unmaintained and thus dropped from nixpkgs.
diff --git a/nixos/modules/i18n/input-method/default.md b/nixos/modules/i18n/input-method/default.md
index c05f8311a0f4..971746ee91ae 100644
--- a/nixos/modules/i18n/input-method/default.md
+++ b/nixos/modules/i18n/input-method/default.md
@@ -160,24 +160,6 @@ The following snippet can be used to configure uim:
 Note: The [](#opt-i18n.inputMethod.uim.toolbar) option can be
 used to choose uim toolbar.
 
-## Hime {#module-services-input-methods-hime}
-
-Hime is an extremely easy-to-use input method framework. It is lightweight,
-stable, powerful and supports many commonly used input methods, including
-Cangjie, Zhuyin, Dayi, Rank, Shrimp, Greek, Korean Pinyin, Latin Alphabet,
-etc...
-
-The following snippet can be used to configure Hime:
-
-```nix
-{
-  i18n.inputMethod = {
-    enable = true;
-    type = "hime";
-  };
-}
-```
-
 ## Kime {#module-services-input-methods-kime}
 
 Kime is Korean IME. it's built with Rust language and let you get simple, safe, fast Korean typing
diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
index 42d974b23d95..bc0f1037ca1e 100644
--- a/nixos/modules/i18n/input-method/default.nix
+++ b/nixos/modules/i18n/input-method/default.nix
@@ -12,7 +12,6 @@ let
     "fcitx5"
     "nabi"
     "uim"
-    "hime"
     "kime"
   ];
 
@@ -86,7 +85,6 @@ in
           - fcitx5: The next generation of fcitx, addons (including engines, dictionaries, skins) can be added using `i18n.inputMethod.fcitx5.addons`.
           - nabi: A Korean input method based on XIM. Nabi doesn't support Qt 5.
           - uim: The universal input method, is a library with a XIM bridge. uim mainly support Chinese, Japanese and Korean.
-          - hime: An extremely easy-to-use input method framework.
           - kime: Koream IME.
         '';
       };
diff --git a/nixos/modules/i18n/input-method/hime.nix b/nixos/modules/i18n/input-method/hime.nix
deleted file mode 100644
index 40349972bccb..000000000000
--- a/nixos/modules/i18n/input-method/hime.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  imcfg = config.i18n.inputMethod;
-in
-{
-  config = lib.mkIf (imcfg.enable && imcfg.type == "hime") {
-    i18n.inputMethod.package = pkgs.hime;
-    environment.variables = {
-      GTK_IM_MODULE = "hime";
-      QT_IM_MODULE = "hime";
-      XMODIFIERS = "@im=hime";
-    };
-    services.xserver.displayManager.sessionCommands = "${pkgs.hime}/bin/hime &";
-  };
-}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7501c7cc9629..e1ca580157d0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -137,7 +137,6 @@
   ./hardware/xpadneo.nix
   ./i18n/input-method/default.nix
   ./i18n/input-method/fcitx5.nix
-  ./i18n/input-method/hime.nix
   ./i18n/input-method/ibus.nix
   ./i18n/input-method/kime.nix
   ./i18n/input-method/nabi.nix
diff --git a/pkgs/by-name/hi/hime/package.nix b/pkgs/by-name/hi/hime/package.nix
deleted file mode 100644
index adc4e2d01a51..000000000000
--- a/pkgs/by-name/hi/hime/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  which,
-  gtk2,
-  gtk3,
-  qt5,
-  libxtst,
-  lib,
-  libchewing,
-  unixtools,
-  anthy,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hime";
-  version = "0.9.11";
-
-  src = fetchFromGitHub {
-    repo = "hime";
-    owner = "hime-ime";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fCqet+foQjI+LpTQ/6Egup1GzXELlL2hgbh0dCKLwPI=";
-  };
-
-  nativeBuildInputs = [
-    which
-    pkg-config
-    unixtools.whereis
-  ];
-  buildInputs = [
-    libxtst
-    gtk2
-    gtk3
-    qt5.qtbase
-    libchewing
-    anthy
-  ];
-
-  preConfigure = "patchShebangs configure";
-  configureFlags = [
-    "--disable-lib64"
-    "--disable-qt5-immodule"
-  ];
-  dontWrapQtApps = true;
-  postFixup = ''
-    hime_rpath=$(patchelf --print-rpath $out/bin/hime)
-    patchelf --set-rpath $out/lib/hime:$hime_rpath $out/bin/hime
-  '';
-
-  meta = {
-    homepage = "http://hime-ime.github.io/";
-    downloadPage = "https://github.com/hime-ime/hime/downloads";
-    description = "Useful input method engine for Asia region";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ yanganto ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1622fb6863a6..11fe44b7a72b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1227,6 +1227,7 @@ mapAliases {
   hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # Added 2025-08-20
   hifiscan = throw "'hifiscan' has been removed due to being archived upstream."; # Added 2026-08-22
   highlight-assertions = throw "'highlight-assertions' has been removed due to lack of upstream maintenance."; # Added 2026-10-15
+  hime = throw "hime has been removed because no active release after November 2020, please use `fcitx5` instead."; # Added 2026-10-28
   himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
   hiraeth = throw "hiraeth has been removed due to being unmaintained upstream";
