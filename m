From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] throne: 1.1.2 -> 1.1.6
Date: Sun, 07 Jun 2026 12:54:44 +0000
Message-ID: <529124.patch.b0620953938f@nixpkgs.nixlore.dev>
In-Reply-To: <529124@nixpkgs.nixlore.dev>
References: <529124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529124/commits/b0620953938ffa6eef7ad8ee03bae29dd009466c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../throne/core-also-check-capabilities.patch |  6 +-
 .../by-name/th/throne/dont-check-parent.patch | 13 ++++
 .../th/throne/fix-autorun-desktop-exec.patch  | 24 ------
 pkgs/by-name/th/throne/fix-desktop-exec.patch | 39 ++++++++++
 .../throne/nixos-disable-setuid-request.patch |  8 +-
 pkgs/by-name/th/throne/package.nix            | 74 +++++++++++++------
 6 files changed, 110 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/th/throne/dont-check-parent.patch
 delete mode 100644 pkgs/by-name/th/throne/fix-autorun-desktop-exec.patch
 create mode 100644 pkgs/by-name/th/throne/fix-desktop-exec.patch

diff --git a/pkgs/by-name/th/throne/core-also-check-capabilities.patch b/pkgs/by-name/th/throne/core-also-check-capabilities.patch
index 5a762ef91ec7..0f12415e5e59 100644
--- a/pkgs/by-name/th/throne/core-also-check-capabilities.patch
+++ b/pkgs/by-name/th/throne/core-also-check-capabilities.patch
@@ -1,7 +1,7 @@
-diff --git a/server.go b/server.go
+diff --git a/core/server/server.go b/core/server/server.go
 index 4499a6d..4c14d1a 100644
---- a/server.go
-+++ b/server.go
+--- a/core/server/server.go
++++ b/core/server/server.go
 @@ -24,6 +24,7 @@ import (
  	"github.com/sagernet/sing-box/experimental/clashapi"
  	"github.com/sagernet/sing/common"
diff --git a/pkgs/by-name/th/throne/dont-check-parent.patch b/pkgs/by-name/th/throne/dont-check-parent.patch
new file mode 100644
index 000000000000..cb2dce830e1e
--- /dev/null
+++ b/pkgs/by-name/th/throne/dont-check-parent.patch
@@ -0,0 +1,13 @@
+diff --git a/core/server/parentcheck/parentcheck.go b/core/server/parentcheck/parentcheck.go
+index 0991a7f..58fd32f 100644
+--- a/core/server/parentcheck/parentcheck.go
++++ b/core/server/parentcheck/parentcheck.go
+@@ -11,6 +11,8 @@ import (
+ )
+ 
+ func CheckParentProcess() {
++	return
++
+ 	parentPath, err := getParentExePath(ParentPID)
+ 	if err != nil {
+ 		log.Fatalf("parent check: cannot read parent executable: %v", err)
diff --git a/pkgs/by-name/th/throne/fix-autorun-desktop-exec.patch b/pkgs/by-name/th/throne/fix-autorun-desktop-exec.patch
deleted file mode 100644
index 2a6d6b357c54..000000000000
--- a/pkgs/by-name/th/throne/fix-autorun-desktop-exec.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/src/sys/linux/AutoRun.cpp b/src/sys/linux/AutoRun.cpp
-index 1fafe35..fe04c75 100644
---- a/src/sys/linux/AutoRun.cpp
-+++ b/src/sys/linux/AutoRun.cpp
-@@ -31,18 +31,9 @@ void AutoRun_SetEnabled(bool enable) {
-     QString desktopFileLocation = userAutoStartPath + appName + QLatin1String(".desktop");
-     QStringList appCmdList;
- 
--    if (QProcessEnvironment::systemEnvironment().contains("APPIMAGE")) {
--        appCmdList << QProcessEnvironment::systemEnvironment().value("APPIMAGE");
--    } else {
--        appCmdList << QApplication::applicationFilePath();
--    }
--
-+    appCmdList << "Throne";
-     appCmdList << "-tray";
- 
--    if (Configs::dataManager->settingsRepo->flag_use_appdata) {
--        appCmdList << "-appdata";
--    }
--
-     if (enable) {
-         if (!QDir().exists(userAutoStartPath) && !QDir().mkpath(userAutoStartPath)) {
-             // qCWarning(lcUtility) << "Could not create autostart folder"
diff --git a/pkgs/by-name/th/throne/fix-desktop-exec.patch b/pkgs/by-name/th/throne/fix-desktop-exec.patch
new file mode 100644
index 000000000000..683c63893a72
--- /dev/null
+++ b/pkgs/by-name/th/throne/fix-desktop-exec.patch
@@ -0,0 +1,39 @@
+diff --git a/src/sys/linux/AutoRun.cpp b/src/sys/linux/AutoRun.cpp
+index 1fafe35..a32e7fe 100644
+--- a/src/sys/linux/AutoRun.cpp
++++ b/src/sys/linux/AutoRun.cpp
+@@ -31,18 +31,9 @@ void AutoRun_SetEnabled(bool enable) {
+     QString desktopFileLocation = userAutoStartPath + appName + QLatin1String(".desktop");
+     QStringList appCmdList;
+ 
+-    if (QProcessEnvironment::systemEnvironment().contains("APPIMAGE")) {
+-        appCmdList << QProcessEnvironment::systemEnvironment().value("APPIMAGE");
+-    } else {
+-        appCmdList << QApplication::applicationFilePath();
+-    }
+-
++    appCmdList << "Throne";
+     appCmdList << "-tray";
+ 
+-    if (Configs::dataManager->settingsRepo->flag_use_appdata) {
+-        appCmdList << "-appdata";
+-    }
+-
+     if (enable) {
+         if (!QDir().exists(userAutoStartPath) && !QDir().mkpath(userAutoStartPath)) {
+             // qCWarning(lcUtility) << "Could not create autostart folder"
+diff --git a/src/sys/linux/UrlScheme.cpp b/src/sys/linux/UrlScheme.cpp
+index 63e4118..a9d3a42 100644
+--- a/src/sys/linux/UrlScheme.cpp
++++ b/src/sys/linux/UrlScheme.cpp
+@@ -14,9 +14,7 @@ static const QString kDesktopId = "throne-url-handler.desktop";
+ // For AppImage the launcher must point at the outer image ($APPIMAGE), not the
+ // extracted binary inside the mount, which disappears after exit.
+ static QString execTarget() {
+-    auto env = QProcessEnvironment::systemEnvironment();
+-    if (env.contains("APPIMAGE")) return env.value("APPIMAGE");
+-    return QApplication::applicationFilePath();
++    return "Throne";
+ }
+ 
+ static QString desktopFilePath() {
diff --git a/pkgs/by-name/th/throne/nixos-disable-setuid-request.patch b/pkgs/by-name/th/throne/nixos-disable-setuid-request.patch
index b5aec5855a8a..72c5bb577d22 100644
--- a/pkgs/by-name/th/throne/nixos-disable-setuid-request.patch
+++ b/pkgs/by-name/th/throne/nixos-disable-setuid-request.patch
@@ -20,15 +20,15 @@ index 9acfee4..c0c313a 100644
 --- a/src/ui/mainwindow.cpp
 +++ b/src/ui/mainwindow.cpp
 @@ -163,8 +163,7 @@ MainWindow::MainWindow(QWidget *parent) : QMainWindow(parent), ui(new Ui::MainWi
-     Configs::dataManager->settingsRepo->core_port = MkPort();
-     if (Configs::dataManager->settingsRepo->core_port <= 0) Configs::dataManager->settingsRepo->core_port = 19810;
+     runOnNewThread([=, this] {GetDeviceDetails(); });
  
+     // Prepare core
 -    auto core_path = QApplication::applicationDirPath() + "/";
 -    core_path += "ThroneCore";
 +    auto core_path = Configs::FindCoreRealPath();
  
-     QStringList args;
-     args.push_back("-port");
+     bool coreDebugMode = (Configs::dataManager->settingsRepo->log_level == "debug");
+ 
 @@ -1296,6 +1295,15 @@ bool MainWindow::get_elevated_permissions(int reason) {
          return true;
      }
diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index 1a4d4a07f668..a75f0fb7e4fa 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   fetchurl,
   makeDesktopItem,
+  nix-update-script,
 
   protobuf,
   protoc-gen-go,
@@ -17,22 +18,23 @@
 
   qt6Packages,
 
-  # override if you want to have more up-to-date rulesets
-  throne-srslist ? fetchurl {
-    url = "https://raw.githubusercontent.com/throneproj/routeprofiles/c637d0bb8a3707eb5e122c81753600d3e18a5969/srslist.h";
-    hash = "sha256-Kf3TAGXi7Y0PhWjdTOZdPUMlimszWkcrQw9zv8pb76s=";
+  # To get the latest revision go to the rule-set branch and get the revision of the last commit
+  # Link: https://github.com/throneproj/routeprofiles/tree/rule-set
+  throne-srslist-info ? {
+    rev = "eb0476e5362638b33254b3793958026bd47eef9f";
+    hash = "sha256-qqeD56cOjn3qxu/Fi6zJ4Sn5RRS+RpgMQKL2s+eRiLM=";
   },
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throne";
-  version = "1.1.2";
+  version = "1.1.6";
 
   src = fetchFromGitHub {
     owner = "throneproj";
     repo = "Throne";
     tag = finalAttrs.version;
-    hash = "sha256-gtbGKyEOTq+1IP7v4ZhVVohGQFlDtP7NbbhyFD2rCnA=";
+    hash = "sha256-qzQWUG4pAnNAtF/FmboNvj/XULCn+ww2ImG/d5DbR5w=";
   };
 
   strictDeps = true;
@@ -60,13 +62,21 @@ stdenv.mkDerivation (finalAttrs: {
     # to make use of security wrappers
     ./nixos-disable-setuid-request.patch
 
-    # sets the Exec field of the auto-run .desktop file to use the Throne binary from PATH
-    ./fix-autorun-desktop-exec.patch
+    # sets the Exec field of the auto-run and the scheme-handler .desktop files to use the Throne binary from PATH
+    ./fix-desktop-exec.patch
   ];
 
-  preBuild = ''
-    ln -s ${throne-srslist} ./srslist.h
-  '';
+  preBuild =
+    let
+      srslist = fetchurl {
+        name = "throne-srslist-${throne-srslist-info.rev}.h";
+        url = "https://raw.githubusercontent.com/throneproj/routeprofiles/${throne-srslist-info.rev}/srslist.h";
+        hash = throne-srslist-info.hash;
+      };
+    in
+    ''
+      ln -s ${srslist} ./srslist.h
+    '';
 
   # we'll wrap manually
   dontWrapQtApps = true;
@@ -100,15 +110,17 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.core = buildGoModule {
     pname = "throne-core";
     inherit (finalAttrs) version src;
-    sourceRoot = "${finalAttrs.src.name}/core/server";
+    modRoot = "./core/server";
 
     patches = [
       # also check cap_net_admin so we don't have to set suid
       ./core-also-check-capabilities.patch
+
+      # disable a security check, which hopefully is not too bad
+      ./dont-check-parent.patch
     ];
 
-    proxyVendor = true;
-    vendorHash = "sha256-G0ev2my+sHQFYdmfkR2Zq3ujSeqi5fZ4BdrnUS8mfDE=";
+    vendorHash = "sha256-1yVQspaI0wLLJ6IrGABTpF3YSL3uhJTbapo1A0hAPZo=";
 
     nativeBuildInputs = [
       protobuf
@@ -116,14 +128,22 @@ stdenv.mkDerivation (finalAttrs: {
       protoc-gen-go-grpc
     ];
 
-    # taken from script/build_go.sh
     preBuild = ''
-      pushd gen
-      protoc -I . --go_out=. --go-grpc_out=. libcore.proto
-      popd
+      # run only if we're not in the FOD fetcher
+      if [ -d vendor ]; then
+        install -Dm755 vendor/github.com/sagernet/cronet-go/lib/"$GOOS"_"$GOARCH"/libcronet.so -t "$out/lib/"
+
+        substituteInPlace vendor/github.com/sagernet/cronet-go/internal/cronet/loader_unix.go \
+          --replace-fail "path = findLibrary()" "path = \"$out/lib/libcronet.so\""
 
-      VERSION_SINGBOX=$(go list -m -f '{{.Version}}' github.com/sagernet/sing-box)
-      ldflags+=("-X 'github.com/sagernet/sing-box/constant.Version=$VERSION_SINGBOX'")
+        # taken from script/build_go.sh
+        pushd gen
+        protoc -I . --go_out=. --go-grpc_out=. libcore.proto
+        popd
+
+        VERSION_SINGBOX=$(go list -m -f '{{.Version}}' github.com/sagernet/sing-box)
+        ldflags+=("-X 'github.com/sagernet/sing-box/constant.Version=$VERSION_SINGBOX'")
+      fi
     '';
 
     # ldflags and tags are taken from script/build_go.sh
@@ -146,12 +166,16 @@ stdenv.mkDerivation (finalAttrs: {
       "badlinkname"
       "tfogo_checklinkname"
       "with_naive_outbound"
-      "with_purego" # prebuilt .a files inside cronet-go are annoying to fix
+      "with_purego" # use prebuilt .so instead of prebuilt .a files for cronet-go
     ];
   };
 
-  # this tricks nix-update into also updating the vendorHash of passthru.core
-  passthru.goModules = finalAttrs.passthru.core.goModules;
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "core"
+    ];
+  };
 
   meta = {
     description = "Qt based cross-platform GUI proxy configuration manager";
@@ -164,5 +188,9 @@ stdenv.mkDerivation (finalAttrs: {
       aleksana
     ];
     platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # libcronet.so used by throne.core
+    ];
   };
 })
