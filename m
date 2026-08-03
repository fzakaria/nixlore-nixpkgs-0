From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sawfish: drop
Date: Mon, 03 Aug 2026 14:37:29 +0000
Message-ID: <548841.patch.933a3cfb9530@nixpkgs.nixlore.dev>
In-Reply-To: <548841@nixpkgs.nixlore.dev>
References: <548841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548841/commits/933a3cfb9530028e969f6ca8280415f5994cdf8c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sawfish has a hard dependency on GTK 2, which is being removed from
Nixpkgs. there has been an issue about a GTK 3 port since 2022
(https://github.com/SawfishWM/sawfish/issues/51) with no response. it
appears to be effectively in maintenance mode upstream so this appears
unlikely to change.
---
 nixos/modules/rename.nix                      |   5 +
 .../services/x11/window-managers/default.nix  |   1 -
 .../services/x11/window-managers/sawfish.nix  |  30 -----
 pkgs/by-name/sa/sawfish/package.nix           | 105 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 5 files changed, 6 insertions(+), 136 deletions(-)
 delete mode 100644 nixos/modules/services/x11/window-managers/sawfish.nix
 delete mode 100644 pkgs/by-name/sa/sawfish/package.nix

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index b1e6aac7735c..762526f4d338 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -416,6 +416,11 @@ in
       The services.xserver.windowManager.ragnarwm module has been removed
       because the corresponding package was removed from nixpkgs.
     '')
+    (mkRemovedOptionModule [ "services" "xserver" "windowManager" "sawfish" ] ''
+      The services.xserver.windowManager.sawfish module and the corresponding
+      package have been removed from Nixpkgs because they depended on the
+      deprecated GTK2 engine.
+    '')
     (mkRemovedOptionModule [
       "services"
       "xmr-stak"
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 388089fcc024..cdbafd49cca3 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -34,7 +34,6 @@ in
     ./pekwm.nix
     ./notion.nix
     ./ratpoison.nix
-    ./sawfish.nix
     ./smallwm.nix
     ./stumpwm.nix
     ./spectrwm.nix
diff --git a/nixos/modules/services/x11/window-managers/sawfish.nix b/nixos/modules/services/x11/window-managers/sawfish.nix
deleted file mode 100644
index cf5e8945c0a2..000000000000
--- a/nixos/modules/services/x11/window-managers/sawfish.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-
-let
-  cfg = config.services.xserver.windowManager.sawfish;
-in
-{
-  ###### interface
-  options = {
-    services.xserver.windowManager.sawfish.enable = mkEnableOption "sawfish";
-  };
-
-  ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
-      name = "sawfish";
-      start = ''
-        ${pkgs.sawfish}/bin/sawfish &
-        waitPID=$!
-      '';
-    };
-    environment.systemPackages = [ pkgs.sawfish ];
-  };
-}
diff --git a/pkgs/by-name/sa/sawfish/package.nix b/pkgs/by-name/sa/sawfish/package.nix
deleted file mode 100644
index 7f74e248d2f4..000000000000
--- a/pkgs/by-name/sa/sawfish/package.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  gdk-pixbuf-xlib,
-  gettext,
-  gtk2-x11,
-  libice,
-  libsm,
-  libxcrypt,
-  libxinerama,
-  libxrandr,
-  libxtst,
-  librep,
-  makeWrapper,
-  pango,
-  pkg-config,
-  rep-gtk,
-  texinfo,
-  which,
-  versionCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sawfish";
-  version = "1.13.0";
-
-  src = fetchFromGitHub {
-    owner = "SawfishWM";
-    repo = "sawfish";
-    tag = "sawfish-${finalAttrs.version}";
-    hash = "sha256-4hxws3afDN9RjO9JCEjEgG4/g6bSycrmiJzRoyNnl3s=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gettext
-    librep
-    makeWrapper
-    pkg-config
-    texinfo
-    which
-  ];
-
-  buildInputs = [
-    gdk-pixbuf-xlib
-    gtk2-x11
-    libice
-    libsm
-    libxcrypt
-    libxinerama
-    libxrandr
-    libxtst
-    librep
-    pango
-    rep-gtk
-  ];
-
-  postPatch = ''
-    sed -e 's|REP_DL_LOAD_PATH=|REP_DL_LOAD_PATH=$(REP_DL_LOAD_PATH):|g' -i Makedefs.in
-    sed -e 's|$(repexecdir)|$(libdir)/rep|g' -i src/Makefile.in
-  '';
-
-  strictDeps = true;
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    for file in $out/lib/sawfish/sawfish-menu \
-             $out/bin/sawfish-about \
-             $out/bin/sawfish-client \
-             $out/bin/sawfish-config \
-             $out/bin/sawfish; do
-      wrapProgram $file \
-        --prefix REP_DL_LOAD_PATH : "$out/lib/rep" \
-        --set REP_LOAD_PATH "$out/share/sawfish/lisp"
-    done
-  '';
-
-  # fixes:
-  # sawfish.h:52:13: error: 'bool' cannot be defined via 'typedef'
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
-
-  meta = {
-    homepage = "http://sawfish.tuxfamily.org/";
-    description = "Extensible, Lisp-based window manager";
-    longDescription = ''
-      Sawfish is an extensible window manager using a Lisp-based scripting
-      language. Its policy is very minimal compared to most window managers. Its
-      aim is simply to manage windows in the most flexible and attractive manner
-      possible. All high-level WM functions are implemented in Lisp for future
-      extensibility or redefinition.
-    '';
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "sawfish";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c389502b95d..c72c0771b375 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2133,6 +2133,7 @@ mapAliases {
   rymcast = throw "'rymcast' has been removed because it depended on the removed webkitgtk_4_0 and has been marked broken since October 2025"; # Added 2026-06-26
   ryujinx = throw "'ryujinx' has been replaced by 'ryubing' as the new upstream"; # Added 2025-07-30
   ryujinx-greemdev = throw "'ryujinx-greemdev' has been renamed to/replaced by 'ryubing'"; # Converted to throw 2025-10-27
+  sawfish = throw "'sawfish' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-08-03
   scantailor = throw "'scantailor' has been renamed to/replaced by 'scantailor-advanced'"; # Converted to throw 2025-10-27
   scaphandre = throw "'scaphandre' was broken with no upstream progress since February 2025"; # Added 2026-06-14
   scitoken-cpp = throw "'scitoken-cpp' has been renamed to/replaced by 'scitokens-cpp'"; # Converted to throw 2025-10-27
