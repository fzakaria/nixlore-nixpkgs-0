From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gui-for-clash,gui-for-singbox: drop
Date: Wed, 27 Aug 2025 00:19:29 +0000
Message-ID: <437340.patch.4003d033cef3@nixpkgs.nixlore.dev>
In-Reply-To: <437340@nixpkgs.nixlore.dev>
References: <437340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437340/commits/4003d033cef3d659c80ae4a3435892fd678f777a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages have no maintainer, and the upstream does not want them to be distributed. https://gui-for-cores.github.io/guide/#note
---
 pkgs/by-name/gu/gui-for-clash/package.nix     | 147 -----------------
 .../xdg-path-and-restart-patch.patch          |  31 ----
 pkgs/by-name/gu/gui-for-singbox/package.nix   | 148 ------------------
 .../xdg-path-and-restart-patch.patch          |  31 ----
 pkgs/top-level/aliases.nix                    |   2 +
 5 files changed, 2 insertions(+), 357 deletions(-)
 delete mode 100644 pkgs/by-name/gu/gui-for-clash/package.nix
 delete mode 100644 pkgs/by-name/gu/gui-for-clash/xdg-path-and-restart-patch.patch
 delete mode 100644 pkgs/by-name/gu/gui-for-singbox/package.nix
 delete mode 100644 pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch

diff --git a/pkgs/by-name/gu/gui-for-clash/package.nix b/pkgs/by-name/gu/gui-for-clash/package.nix
deleted file mode 100644
index ffa7591ef6d5..000000000000
--- a/pkgs/by-name/gu/gui-for-clash/package.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  autoPatchelfHook,
-  copyDesktopItems,
-  nodejs,
-  pkg-config,
-  pnpm_10,
-  wails,
-  webkitgtk_4_1,
-  makeDesktopItem,
-  nix-update-script,
-}:
-
-let
-  pname = "gui-for-clash";
-  version = "1.9.8";
-
-  src = fetchFromGitHub {
-    owner = "GUI-for-Cores";
-    repo = "GUI.for.Clash";
-    tag = "v${version}";
-    hash = "sha256-YwolOIN4pQ9ykXruKAetUDMFkNnQppkzioDNlrPefL8=";
-  };
-
-  metaCommon = {
-    homepage = "https://github.com/GUI-for-Cores/GUI.for.Clash";
-    license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ ];
-  };
-
-  frontend = stdenv.mkDerivation (finalAttrs: {
-    inherit pname version src;
-
-    sourceRoot = "${finalAttrs.src.name}/frontend";
-
-    nativeBuildInputs = [
-      nodejs
-      pnpm_10.configHook
-    ];
-
-    pnpmDeps = pnpm_10.fetchDeps {
-      inherit (finalAttrs)
-        pname
-        version
-        src
-        sourceRoot
-        ;
-      fetcherVersion = 2;
-      hash = "sha256-iVD/9uTK3cUzKE20pJk67uk53UCtfj/YCpgwgxmmg8k=";
-    };
-
-    buildPhase = ''
-      runHook preBuild
-
-      pnpm run build-only
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      cp -r dist $out
-
-      runHook postInstall
-    '';
-
-    meta = metaCommon // {
-      description = "GUI program developed by vue3";
-      platforms = lib.platforms.all;
-    };
-  });
-in
-buildGoModule {
-  inherit pname version src;
-
-  patches = [ ./xdg-path-and-restart-patch.patch ];
-
-  # As we need the $out reference, we can't use `replaceVars` here.
-  postPatch = ''
-    substituteInPlace bridge/bridge.go \
-      --subst-var out
-  '';
-
-  vendorHash = "sha256-7pFjfUFkpXyYEVjiXbfFUC7FQSlZubKJJ5MI8WY0IVA=";
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    copyDesktopItems
-    pkg-config
-    wails
-  ];
-
-  buildInputs = [ webkitgtk_4_1 ];
-
-  preBuild = ''
-    cp -r ${frontend} frontend/dist
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    wails build -m -s -trimpath -skipbindings -devtools -tags webkit2_41 -o GUI.for.Clash
-
-    runHook postBuild
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "gui-for-clash";
-      exec = "GUI.for.Clash";
-      icon = "gui-for-clash";
-      genericName = "GUI.for.Clash";
-      desktopName = "GUI.for.Clash";
-      categories = [ "Network" ];
-      keywords = [ "Proxy" ];
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm 0755 build/bin/GUI.for.Clash $out/bin/GUI.for.Clash
-    install -Dm 0644 build/appicon.png $out/share/icons/hicolor/256x256/apps/gui-for-clash.png
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit frontend;
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "frontend"
-      ];
-    };
-  };
-
-  meta = metaCommon // {
-    description = "Clash GUI program developed by vue3 + wails";
-    mainProgram = "GUI.for.Clash";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gu/gui-for-clash/xdg-path-and-restart-patch.patch b/pkgs/by-name/gu/gui-for-clash/xdg-path-and-restart-patch.patch
deleted file mode 100644
index bc37666aaf5c..000000000000
--- a/pkgs/by-name/gu/gui-for-clash/xdg-path-and-restart-patch.patch
+++ /dev/null
@@ -1,31 +0,0 @@
---- a/bridge/bridge.go
-+++ b/bridge/bridge.go
-@@ -41,13 +41,13 @@
- }
-
- func CreateApp(fs embed.FS) *App {
--	exePath, err := os.Executable()
--	if err != nil {
--		panic(err)
-+	Env.AppName = "GUI.for.Clash"
-+	xdgDataHome := os.Getenv("XDG_DATA_HOME")
-+	if xdgDataHome == "" {
-+		homeDir, _ := os.UserHomeDir()
-+		xdgDataHome = filepath.Join(homeDir, ".local", "share")
- 	}
--
--	Env.BasePath = filepath.Dir(exePath)
--	Env.AppName = filepath.Base(exePath)
-+	Env.BasePath = filepath.Join(xdgDataHome, Env.AppName)
-
- 	if slices.Contains(os.Args, "tasksch") {
- 		Env.FromTaskSch = true
-@@ -76,7 +76,7 @@
- }
-
- func (a *App) RestartApp() FlagResult {
--	exePath := Env.BasePath + "/" + Env.AppName
-+	exePath := "@out@/bin" + "/" + Env.AppName
-
- 	cmd := exec.Command(exePath)
- 	SetCmdWindowHidden(cmd)
diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
deleted file mode 100644
index 17127d567eb7..000000000000
--- a/pkgs/by-name/gu/gui-for-singbox/package.nix
+++ /dev/null
@@ -1,148 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  autoPatchelfHook,
-  copyDesktopItems,
-  nodejs,
-  pkg-config,
-  pnpm_10,
-  wails,
-  webkitgtk_4_1,
-  makeDesktopItem,
-  nix-update-script,
-}:
-
-let
-  pname = "gui-for-singbox";
-  version = "1.9.8";
-
-  src = fetchFromGitHub {
-    owner = "GUI-for-Cores";
-    repo = "GUI.for.SingBox";
-    tag = "v${version}";
-    hash = "sha256-9Vai/C9cJgqM3n+FzFPXismR5vF6eQNJHdI7o47zinI=";
-  };
-
-  metaCommon = {
-    homepage = "https://github.com/GUI-for-Cores/GUI.for.SingBox";
-    license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ ];
-  };
-
-  frontend = stdenv.mkDerivation (finalAttrs: {
-    inherit pname version src;
-
-    sourceRoot = "${finalAttrs.src.name}/frontend";
-
-    nativeBuildInputs = [
-      nodejs
-      pnpm_10.configHook
-    ];
-
-    pnpmDeps = pnpm_10.fetchDeps {
-      inherit (finalAttrs)
-        pname
-        version
-        src
-        sourceRoot
-        ;
-      fetcherVersion = 2;
-      hash = "sha256-iVD/9uTK3cUzKE20pJk67uk53UCtfj/YCpgwgxmmg8k=";
-    };
-
-    buildPhase = ''
-      runHook preBuild
-
-      pnpm run build-only
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      cp -r dist $out
-
-      runHook postInstall
-    '';
-
-    meta = metaCommon // {
-      description = "GUI program developed by vue3";
-      platforms = lib.platforms.all;
-    };
-  });
-in
-
-buildGoModule {
-  inherit pname version src;
-
-  patches = [ ./xdg-path-and-restart-patch.patch ];
-
-  # As we need the $out reference, we can't use `replaceVars` here.
-  postPatch = ''
-    substituteInPlace bridge/bridge.go \
-      --subst-var out
-  '';
-
-  vendorHash = "sha256-7pFjfUFkpXyYEVjiXbfFUC7FQSlZubKJJ5MI8WY0IVA=";
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    copyDesktopItems
-    pkg-config
-    wails
-  ];
-
-  buildInputs = [ webkitgtk_4_1 ];
-
-  preBuild = ''
-    cp -r ${frontend} frontend/dist
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    wails build -m -s -trimpath -skipbindings -devtools -tags webkit2_41 -o GUI.for.SingBox
-
-    runHook postBuild
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "gui-for-singbox";
-      exec = "GUI.for.SingBox";
-      icon = "gui-for-singbox";
-      genericName = "GUI.for.SingBox";
-      desktopName = "GUI.for.SingBox";
-      categories = [ "Network" ];
-      keywords = [ "Proxy" ];
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm 0755 build/bin/GUI.for.SingBox $out/bin/GUI.for.SingBox
-    install -Dm 0644 build/appicon.png $out/share/icons/hicolor/256x256/apps/gui-for-singbox.png
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit frontend;
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "frontend"
-      ];
-    };
-  };
-
-  meta = metaCommon // {
-    description = "SingBox GUI program developed by vue3 + wails";
-    mainProgram = "GUI.for.SingBox";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch b/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
deleted file mode 100644
index bae3b26457e2..000000000000
--- a/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
+++ /dev/null
@@ -1,31 +0,0 @@
---- a/bridge/bridge.go
-+++ b/bridge/bridge.go
-@@ -41,13 +41,13 @@
- }
-
- func CreateApp(fs embed.FS) *App {
--	exePath, err := os.Executable()
--	if err != nil {
--		panic(err)
-+	Env.AppName = "GUI.for.SingBox"
-+	xdgDataHome := os.Getenv("XDG_DATA_HOME")
-+	if xdgDataHome == "" {
-+		homeDir, _ := os.UserHomeDir()
-+		xdgDataHome = filepath.Join(homeDir, ".local", "share")
- 	}
--
--	Env.BasePath = filepath.Dir(exePath)
--	Env.AppName = filepath.Base(exePath)
-+	Env.BasePath = filepath.Join(xdgDataHome, Env.AppName)
-
- 	if slices.Contains(os.Args, "tasksch") {
- 		Env.FromTaskSch = true
-@@ -76,7 +76,7 @@
- }
-
- func (a *App) RestartApp() FlagResult {
--	exePath := Env.BasePath + "/" + Env.AppName
-+	exePath := "@basepath@/bin" + "/" + Env.AppName
-
- 	cmd := exec.Command(exePath)
- 	SetCmdWindowHidden(cmd)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..fc22488a059f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1125,6 +1125,8 @@ mapAliases {
   gtkextra = throw "'gtkextra' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   gtkperf = throw "'gtkperf' has been removed due to lack of maintenance upstream"; # Added 2024-09-14
   guardian-agent = throw "'guardian-agent' has been removed, as it hasn't been maintained upstream in years and accumulated many vulnerabilities"; # Added 2024-06-09
+  gui-for-clash = throw "'gui-for-clash' has been removed due to lack of maintenance"; # Added 2025-08-27
+  gui-for-singbox = throw "'gui-for-singbox' has been removed due to lack of maintenance"; # Added 2025-08-27
   guile-disarchive = disarchive; # Added 2023-10-27
   guile-sdl = throw "guile-sdl has been removed, as it was broken"; # Added 2025-08-25
   gutenprintBin = gutenprint-bin; # Added 2025-08-21
