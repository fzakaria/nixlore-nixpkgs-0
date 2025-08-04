From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] throne: init at 1.0.0 (renamed from nekoray)
Date: Mon, 04 Aug 2025 14:33:31 +0000
Message-ID: <430949.patch.41a216f7e268@nixpkgs.nixlore.dev>
In-Reply-To: <430949@nixpkgs.nixlore.dev>
References: <430949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430949/commits/41a216f7e2688b98c6b7af5b6f4a4c1100e553ee
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../core-also-check-capabilities.patch        |  43 -----
 .../nixos-disable-setuid-request.patch        |  47 ------
 pkgs/by-name/ne/nekoray/package.nix           | 149 -----------------
 ...arch-for-geodata-in-install-location.patch |  13 --
 .../throne/core-also-check-capabilities.patch |  42 +++++
 .../throne/nixos-disable-setuid-request.patch |  47 ++++++
 pkgs/by-name/th/throne/package.nix            | 154 ++++++++++++++++++
 ...arch-for-geodata-in-install-location.patch |  13 ++
 pkgs/top-level/aliases.nix                    |   1 +
 9 files changed, 257 insertions(+), 252 deletions(-)
 delete mode 100644 pkgs/by-name/ne/nekoray/core-also-check-capabilities.patch
 delete mode 100644 pkgs/by-name/ne/nekoray/nixos-disable-setuid-request.patch
 delete mode 100644 pkgs/by-name/ne/nekoray/package.nix
 delete mode 100644 pkgs/by-name/ne/nekoray/search-for-geodata-in-install-location.patch
 create mode 100644 pkgs/by-name/th/throne/core-also-check-capabilities.patch
 create mode 100644 pkgs/by-name/th/throne/nixos-disable-setuid-request.patch
 create mode 100644 pkgs/by-name/th/throne/package.nix
 create mode 100644 pkgs/by-name/th/throne/search-for-geodata-in-install-location.patch

diff --git a/pkgs/by-name/ne/nekoray/core-also-check-capabilities.patch b/pkgs/by-name/ne/nekoray/core-also-check-capabilities.patch
deleted file mode 100644
index d477100b172f..000000000000
--- a/pkgs/by-name/ne/nekoray/core-also-check-capabilities.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-diff --git a/server.go b/server.go
-index c2a6be0..8aeca1c 100644
---- a/server.go
-+++ b/server.go
-@@ -11,6 +11,7 @@ import (
- 	E "github.com/sagernet/sing/common/exceptions"
- 	"github.com/sagernet/sing/common/metadata"
- 	"github.com/sagernet/sing/service"
-+	"golang.org/x/sys/unix"
- 	"log"
- 	"nekobox_core/gen"
- 	"nekobox_core/internal/boxbox"
-@@ -359,13 +360,25 @@ func (s *server) CompileGeoSiteToSrs(ctx context.Context, in *gen.CompileGeoSite
- }
- 
- func (s *server) IsPrivileged(ctx context.Context, _ *gen.EmptyReq) (*gen.IsPrivilegedResponse, error) {
--	if runtime.GOOS == "windows" {
--		return &gen.IsPrivilegedResponse{
--			HasPrivilege: false,
--		}, nil
-+	ret := false
-+	if runtime.GOOS == "windows" || os.Geteuid() == 0 {
-+		ret = true
-+	} else if runtime.GOOS == "linux" {
-+		caps := unix.CapUserHeader{
-+			Version: unix.LINUX_CAPABILITY_VERSION_3,
-+			Pid:     0, // current
-+		}
-+		var data [2]unix.CapUserData
-+		err := unix.Capget(&caps, &data[0])
-+		if err != nil {
-+			ret = false
-+		} else {
-+			// CAP_NET_ADMIN = 12
-+			ret = (data[0].Effective & (1 << unix.CAP_NET_ADMIN)) != 0
-+		}
- 	}
- 
--	return &gen.IsPrivilegedResponse{HasPrivilege: os.Geteuid() == 0}, nil
-+	return &gen.IsPrivilegedResponse{HasPrivilege: ret}, nil
- }
- 
- func (s *server) SpeedTest(ctx context.Context, in *gen.SpeedTestRequest) (*gen.SpeedTestResponse, error) {
diff --git a/pkgs/by-name/ne/nekoray/nixos-disable-setuid-request.patch b/pkgs/by-name/ne/nekoray/nixos-disable-setuid-request.patch
deleted file mode 100644
index ade76eb9decd..000000000000
--- a/pkgs/by-name/ne/nekoray/nixos-disable-setuid-request.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-diff --git a/src/global/NekoGui.cpp b/src/global/NekoGui.cpp
-index 7943d7a..5bb20cc 100644
---- a/src/global/NekoGui.cpp
-+++ b/src/global/NekoGui.cpp
-@@ -355,6 +355,12 @@ namespace NekoGui {
-     // System Utils
- 
-     QString FindNekoBoxCoreRealPath() {
-+        // find in PATH first
-+        QString path = QStandardPaths::findExecutable("nekobox_core");
-+        if (!path.isEmpty()) {
-+            return path;
-+        }
-+
-         auto fn = QApplication::applicationDirPath() + "/nekobox_core";
-         auto fi = QFileInfo(fn);
-         if (fi.isSymLink()) return fi.symLinkTarget();
-diff --git a/src/ui/mainwindow.cpp b/src/ui/mainwindow.cpp
-index 9aa46b2..ba7137a 100644
---- a/src/ui/mainwindow.cpp
-+++ b/src/ui/mainwindow.cpp
-@@ -125,8 +125,7 @@ MainWindow::MainWindow(QWidget *parent) : QMainWindow(parent), ui(new Ui::MainWi
-     NekoGui::dataStore->core_port = MkPort();
-     if (NekoGui::dataStore->core_port <= 0) NekoGui::dataStore->core_port = 19810;
- 
--    auto core_path = QApplication::applicationDirPath() + "/";
--    core_path += "nekobox_core";
-+    auto core_path = NekoGui::FindNekoBoxCoreRealPath();
- 
-     QStringList args;
-     args.push_back("nekobox");
-@@ -844,6 +843,15 @@ bool MainWindow::get_elevated_permissions(int reason) {
-         return true;
-     }
-     if (NekoGui::IsAdmin()) return true;
-+    QMessageBox::critical(
-+        GetMessageBoxParent(),
-+        tr("Unable to elevate privileges when installed with Nix"),
-+        tr("Due to the read-only property of Nix store, we cannot set suid for nekobox_core. If you are using NixOS, please set `programs.nekoray.tunMode.enable` option to elevate privileges."),
-+        QMessageBox::Ok
-+    );
-+    return false;
-+    // The following code isn't effective, preserve to avoid merge conflict
-+
- #ifdef Q_OS_LINUX
-     if (!Linux_HavePkexec()) {
-         MessageBoxWarning(software_name, "Please install \"pkexec\" first.");
diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
deleted file mode 100644
index ba6d1084e792..000000000000
--- a/pkgs/by-name/ne/nekoray/package.nix
+++ /dev/null
@@ -1,149 +0,0 @@
-{
-  lib,
-  stdenv,
-
-  buildGoModule,
-  fetchFromGitHub,
-  fetchpatch,
-  makeDesktopItem,
-
-  cmake,
-  copyDesktopItems,
-  ninja,
-
-  protobuf,
-  qt6Packages,
-
-  sing-geoip,
-  sing-geosite,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nekoray";
-  version = "4.3.7";
-
-  src = fetchFromGitHub {
-    owner = "Mahdi-zarei";
-    repo = "nekoray";
-    tag = finalAttrs.version;
-    hash = "sha256-oRoHu9mt4LiGJFe2OEATbPQ8buYT/6o9395BxYg1qKI=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    copyDesktopItems
-    ninja
-    qt6Packages.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    protobuf
-    qt6Packages.qtbase
-    qt6Packages.qttools
-  ];
-
-  cmakeFlags = [
-    # makes sure the app uses the user's config directory to store it's non-static content
-    # it's essentially the same as always setting the -appdata flag when running the program
-    (lib.cmakeBool "NKR_PACKAGE" true)
-  ];
-
-  patches = [
-    # if compiled with NKR_PACKAGE, nekoray assumes geoip.db and geosite.db will be found in ~/.config/nekoray
-    # we already package those two files in nixpkgs
-    # we can't place file at that location using our builder so we must change the search directory to be relative to the built executable
-    ./search-for-geodata-in-install-location.patch
-
-    # disable suid request as it cannot be applied to nekobox_core in nix store
-    # and prompt users to use NixOS module instead. And use nekobox_core from PATH
-    # to make use of security wrappers
-    ./nixos-disable-setuid-request.patch
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 nekoray "$out/share/nekoray/nekoray"
-    install -Dm644 "$src/res/public/nekobox.png" "$out/share/icons/hicolor/256x256/apps/nekoray.png"
-
-    mkdir -p "$out/bin"
-    ln -s "$out/share/nekoray/nekoray" "$out/bin"
-
-    # nekoray looks for other files and cores in the same directory it's located at
-    ln -s ${finalAttrs.passthru.nekobox-core}/bin/nekobox_core "$out/share/nekoray/nekobox_core"
-
-    # our patch also makes nekoray look for geodata files next to the executable
-    ln -s ${sing-geoip}/share/sing-box/geoip.db "$out/share/nekoray/geoip.db"
-    ln -s ${sing-geosite}/share/sing-box/geosite.db "$out/share/nekoray/geosite.db"
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "nekoray";
-      desktopName = "Nekoray";
-      exec = "nekoray";
-      icon = "nekoray";
-      comment = finalAttrs.meta.description;
-      terminal = false;
-      categories = [ "Network" ];
-    })
-  ];
-
-  passthru.nekobox-core = buildGoModule {
-    pname = "nekobox-core";
-    inherit (finalAttrs) version src;
-    sourceRoot = "${finalAttrs.src.name}/core/server";
-
-    patches = [
-      # also check cap_net_admin so we don't have to set suid
-      ./core-also-check-capabilities.patch
-
-      # adds missing entries to the lockfile
-      # can be removed next update
-      (fetchpatch {
-        name = "fix-lockfile.patch";
-        url = "https://github.com/Mahdi-zarei/nekoray/commit/6f9b2c69e21b0b86242fcc5731f21561373d0963.patch";
-        stripLen = 2;
-        hash = "sha256-LDLgCQUXOqaV++6Z4/8r2IaBM+Kz/LckjVsvZn/0lLM=";
-      })
-    ];
-
-    vendorHash = "sha256-6Q6Qi3QQOmuLBaV4t/CEER6s1MUvL7ER6Hfm44sQk4M=";
-
-    # ldflags and tags are taken from script/build_go.sh
-    ldflags = [
-      "-w"
-      "-s"
-      "-X github.com/sagernet/sing-box/constant.Version=${finalAttrs.version}"
-    ];
-
-    tags = [
-      "with_clash_api"
-      "with_gvisor"
-      "with_quic"
-      "with_wireguard"
-      "with_utls"
-      "with_ech"
-      "with_dhcp"
-    ];
-  };
-
-  # this tricks nix-update into also updating the vendorHash of nekobox-core
-  passthru.goModules = finalAttrs.passthru.nekobox-core.goModules;
-
-  meta = {
-    description = "Qt based cross-platform GUI proxy configuration manager";
-    homepage = "https://github.com/Mahdi-zarei/nekoray";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "nekoray";
-    maintainers = with lib.maintainers; [
-      tomasajt
-      aleksana
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ne/nekoray/search-for-geodata-in-install-location.patch b/pkgs/by-name/ne/nekoray/search-for-geodata-in-install-location.patch
deleted file mode 100644
index 1af2e727bc41..000000000000
--- a/pkgs/by-name/ne/nekoray/search-for-geodata-in-install-location.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/global/NekoGui.cpp b/src/global/NekoGui.cpp
-index d9be515..15de64b 100644
---- a/src/global/NekoGui.cpp
-+++ b/src/global/NekoGui.cpp
-@@ -426,8 +426,6 @@ namespace NekoGui {
-     };
- 
-     QString GetBasePath() {
--        if (dataStore->flag_use_appdata) return QStandardPaths::writableLocation(
--              QStandardPaths::AppConfigLocation);
-         return qApp->applicationDirPath();
-     }
- 
diff --git a/pkgs/by-name/th/throne/core-also-check-capabilities.patch b/pkgs/by-name/th/throne/core-also-check-capabilities.patch
new file mode 100644
index 000000000000..4e8312f14a38
--- /dev/null
+++ b/pkgs/by-name/th/throne/core-also-check-capabilities.patch
@@ -0,0 +1,42 @@
+diff --git a/server.go b/server.go
+index e2f2ab3..f81812f 100644
+--- a/server.go
++++ b/server.go
+@@ -16,6 +16,7 @@ import (
+ 	E "github.com/sagernet/sing/common/exceptions"
+ 	"github.com/sagernet/sing/common/metadata"
+ 	"github.com/sagernet/sing/service"
++	"golang.org/x/sys/unix"
+ 	"log"
+ 	"os"
+ 	"runtime"
+@@ -349,12 +350,25 @@ func (s *server) CompileGeoSiteToSrs(in *gen.CompileGeoSiteToSrsRequest, out *ge
+ }
+ 
+ func (s *server) IsPrivileged(in *gen.EmptyReq, out *gen.IsPrivilegedResponse) error {
+-	if runtime.GOOS == "windows" {
+-		out.HasPrivilege = To(false)
+-		return nil
++	ret := false
++	if runtime.GOOS == "windows" || os.Geteuid() == 0 {
++		ret = true
++	} else if runtime.GOOS == "linux" {
++		caps := unix.CapUserHeader{
++			Version: unix.LINUX_CAPABILITY_VERSION_3,
++			Pid:     0, // current
++		}
++		var data [2]unix.CapUserData
++		err := unix.Capget(&caps, &data[0])
++		if err != nil {
++			ret = false
++		} else {
++			// CAP_NET_ADMIN = 12
++			ret = (data[0].Effective & (1 << unix.CAP_NET_ADMIN)) != 0
++		}
+ 	}
+ 
+-	out.HasPrivilege = To(os.Geteuid() == 0)
++	out.HasPrivilege = To(ret)
+ 	return nil
+ }
+ 
diff --git a/pkgs/by-name/th/throne/nixos-disable-setuid-request.patch b/pkgs/by-name/th/throne/nixos-disable-setuid-request.patch
new file mode 100644
index 000000000000..2bf3dfbc411a
--- /dev/null
+++ b/pkgs/by-name/th/throne/nixos-disable-setuid-request.patch
@@ -0,0 +1,47 @@
+diff --git a/src/global/Configs.cpp b/src/global/Configs.cpp
+index 7943d7a..5bb20cc 100644
+--- a/src/global/Configs.cpp
++++ b/src/global/Configs.cpp
+@@ -355,6 +355,12 @@ namespace Configs {
+     // System Utils
+ 
+     QString FindCoreRealPath() {
++        // find in PATH first
++        QString path = QStandardPaths::findExecutable("throne-core");
++        if (!path.isEmpty()) {
++            return path;
++        }
++
+         auto fn = QApplication::applicationDirPath() + "/Core";
+         auto fi = QFileInfo(fn);
+         if (fi.isSymLink()) return fi.symLinkTarget();
+diff --git a/src/ui/mainwindow.cpp b/src/ui/mainwindow.cpp
+index 9aa46b2..ba7137a 100644
+--- a/src/ui/mainwindow.cpp
++++ b/src/ui/mainwindow.cpp
+@@ -125,8 +125,7 @@ MainWindow::MainWindow(QWidget *parent) : QMainWindow(parent), ui(new Ui::MainWi
+     Configs::dataStore->core_port = MkPort();
+     if (Configs::dataStore->core_port <= 0) Configs::dataStore->core_port = 19810;
+ 
+-    auto core_path = QApplication::applicationDirPath() + "/";
+-    core_path += "Core";
++    auto core_path = Configs::FindCoreRealPath();
+ 
+     QStringList args;
+     args.push_back("-port");
+@@ -844,6 +843,15 @@ bool MainWindow::get_elevated_permissions(int reason) {
+         return true;
+     }
+     if (Configs::IsAdmin()) return true;
++    QMessageBox::critical(
++        GetMessageBoxParent(),
++        tr("Unable to elevate privileges when installed with Nix"),
++        tr("Due to the read-only property of Nix store, we cannot set suid for throne-core. If you are using NixOS, please set `programs.throne.tunMode.enable` option to elevate privileges."),
++        QMessageBox::Ok
++    );
++    return false;
++    // The following code isn't effective, preserve to avoid merge conflict
++
+ #ifdef Q_OS_LINUX
+     if (!Linux_HavePkexec()) {
+         MessageBoxWarning(software_name, "Please install \"pkexec\" first.");
diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
new file mode 100644
index 000000000000..371743f0d7d3
--- /dev/null
+++ b/pkgs/by-name/th/throne/package.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  stdenv,
+
+  buildGoModule,
+  fetchFromGitHub,
+  makeDesktopItem,
+
+  protobuf,
+  protoc-gen-go,
+  protorpc,
+
+  cmake,
+  copyDesktopItems,
+  ninja,
+
+  qt6Packages,
+
+  sing-geoip,
+  sing-geosite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "throne";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "throneproj";
+    repo = "Throne";
+    tag = finalAttrs.version;
+    hash = "sha256-CN0zf3Zp6G++fzvmsEfyZVM3pN08CorsejR1Q4ooGXo=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    ninja
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6Packages.qtbase
+    qt6Packages.qttools
+  ];
+
+  cmakeFlags = [
+    # makes sure the app uses the user's config directory to store it's non-static content
+    # it's essentially the same as always setting the -appdata flag when running the program
+    (lib.cmakeBool "NKR_PACKAGE" true)
+  ];
+
+  patches = [
+    # if compiled with NKR_PACKAGE, Throne assumes geoip.db and geosite.db will be found in ~/.config/Throne
+    # we already package those two files in nixpkgs
+    # we can't place file at that location using our builder so we must change the search directory to be relative to the built executable
+    ./search-for-geodata-in-install-location.patch
+
+    # disable suid request as it cannot be applied to throne-core in nix store
+    # and prompt users to use NixOS module instead. And use throne-core from PATH
+    # to make use of security wrappers
+    ./nixos-disable-setuid-request.patch
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 Throne -t "$out/share/throne/"
+    install -Dm644 "$src/res/public/Throne.png" -t "$out/share/icons/hicolor/512x512/apps/"
+
+    mkdir -p "$out/bin"
+    ln -s "$out/share/throne/Throne" "$out/bin/"
+
+    ln -s ${finalAttrs.passthru.core}/bin/Core "$out/share/throne/Core"
+
+    # our patch makes Throne look for geodata files next to the executable
+    ln -s ${sing-geoip}/share/sing-box/geoip.db "$out/share/throne/geoip.db"
+    ln -s ${sing-geosite}/share/sing-box/geosite.db "$out/share/throne/geosite.db"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "throne";
+      desktopName = "Throne";
+      exec = "Throne";
+      icon = "Throne";
+      comment = finalAttrs.meta.description;
+      terminal = false;
+      categories = [ "Network" ];
+    })
+  ];
+
+  passthru.core = buildGoModule {
+    pname = "throne-core";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/core/server";
+
+    patches = [
+      # also check cap_net_admin so we don't have to set suid
+      ./core-also-check-capabilities.patch
+    ];
+
+    proxyVendor = true;
+    vendorHash = "sha256-W6T/vqZgWDVz1WCxx2eArnP7bVm2D2+RM/cZSSY+Hbo=";
+
+    nativeBuildInputs = [
+      protobuf
+      protoc-gen-go
+      protorpc
+    ];
+
+    # taken from script/build_go.sh
+    preBuild = ''
+      pushd gen
+      protoc -I . --go_out=. --protorpc_out=. libcore.proto
+      popd
+    '';
+
+    # ldflags and tags are taken from script/build_go.sh
+    ldflags = [
+      "-w"
+      "-s"
+      "-X github.com/sagernet/sing-box/constant.Version=${finalAttrs.version}"
+    ];
+
+    tags = [
+      "with_clash_api"
+      "with_gvisor"
+      "with_quic"
+      "with_wireguard"
+      "with_utls"
+      "with_ech"
+      "with_dhcp"
+    ];
+  };
+
+  # this tricks nix-update into also updating the vendorHash of throne-core
+  passthru.goModules = finalAttrs.passthru.core.goModules;
+
+  meta = {
+    description = "Qt based cross-platform GUI proxy configuration manager";
+    homepage = "https://github.com/throneproj/Throne";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "Throne";
+    maintainers = with lib.maintainers; [
+      tomasajt
+      aleksana
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/th/throne/search-for-geodata-in-install-location.patch b/pkgs/by-name/th/throne/search-for-geodata-in-install-location.patch
new file mode 100644
index 000000000000..91e5ad16d923
--- /dev/null
+++ b/pkgs/by-name/th/throne/search-for-geodata-in-install-location.patch
@@ -0,0 +1,13 @@
+diff --git a/src/global/Configs.cpp b/src/global/Configs.cpp
+index d9be515..15de64b 100644
+--- a/src/global/Configs.cpp
++++ b/src/global/Configs.cpp
+@@ -426,8 +426,6 @@ namespace Configs {
+     };
+ 
+     QString GetBasePath() {
+-        if (dataStore->flag_use_appdata) return QStandardPaths::writableLocation(
+-              QStandardPaths::AppConfigLocation);
+         return qApp->applicationDirPath();
+     }
+ 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f8650a3795bd..86be01e4e52f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1068,6 +1068,7 @@ mapAliases {
   nats-streaming-server = throw "'nats-streaming-server' has been removed as critical bug fixes and security fixes will no longer be performed as of June of 2023"; # added 2025-10-13
   ncdu_2 = throw "'ncdu_2' has been renamed to/replaced by 'ncdu'"; # Converted to throw 2025-10-27
   neardal = throw "neardal has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-29
+  nekoray = lib.warnOnInstantiate "nekoray has been renamed to throne" throne; # Added 2025-11-10
   neocities-cli = throw "'neocities-cli' has been renamed to/replaced by 'neocities'"; # Converted to throw 2025-10-27
   netbox_4_1 = throw "netbox 4.1 series has been removed as it was EOL"; # Added 2025-10-14
   netbsdCross = throw "'netbsdCross' has been renamed to/replaced by 'netbsd'"; # Converted to throw 2025-10-27
