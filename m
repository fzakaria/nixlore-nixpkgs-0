From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-settings: init at 1.0.0
Date: Sun, 01 Nov 2026 06:04:14 +0000
Message-ID: <581660.patch.565795856f55@nixpkgs.nixlore.dev>
In-Reply-To: <581660@nixpkgs.nixlore.dev>
References: <581660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581660/commits/565795856f55cbef66b207dc01b3aa5160b8ed4b
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/framework-settings.nix | 24 +++++
 .../fr/framework-settings/frameworkd.nix      | 31 +++++++
 .../by-name/fr/framework-settings/package.nix | 89 +++++++++++++++++++
 4 files changed, 145 insertions(+)
 create mode 100644 nixos/modules/programs/framework-settings.nix
 create mode 100644 pkgs/by-name/fr/framework-settings/frameworkd.nix
 create mode 100644 pkgs/by-name/fr/framework-settings/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b666b37bbe0..61d2404e7eac 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -226,6 +226,7 @@
   ./programs/flashrom.nix
   ./programs/flexoptix-app.nix
   ./programs/foot
+  ./programs/framework-settings.nix
   ./programs/freetds.nix
   ./programs/fuse.nix
   ./programs/fzf.nix
diff --git a/nixos/modules/programs/framework-settings.nix b/nixos/modules/programs/framework-settings.nix
new file mode 100644
index 000000000000..15f6714ba79b
--- /dev/null
+++ b/nixos/modules/programs/framework-settings.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.framework-settings;
+in
+{
+  options.programs.framework-settings = {
+    enable = lib.mkEnableOption "framework-settings";
+    package = lib.mkPackageOption pkgs "framework-settings" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
+    security.polkit.enable = true;
+    systemd.packages = [ cfg.package ];
+    # Reapply write-only hardware settings after reboot.
+    systemd.services.frameworkd.wantedBy = [ "multi-user.target" ];
+  };
+}
diff --git a/pkgs/by-name/fr/framework-settings/frameworkd.nix b/pkgs/by-name/fr/framework-settings/frameworkd.nix
new file mode 100644
index 000000000000..c864c72f6df0
--- /dev/null
+++ b/pkgs/by-name/fr/framework-settings/frameworkd.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  pkg-config,
+  rustPlatform,
+  udev,
+
+  src,
+  version,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "frameworkd";
+  inherit src version;
+  sourceRoot = "${src.name}/daemon";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  cargoHash = "sha256-9ij55dKL6GAcSB+Dh5GsorjF5GWYvdeF1FHMKmT3R+8=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ udev ];
+
+  meta = {
+    description = "DBus daemon for framework configuration";
+    homepage = "https://github.com/flamingspaz/framework-settings";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "frameworkd";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/fr/framework-settings/package.nix b/pkgs/by-name/fr/framework-settings/package.nix
new file mode 100644
index 000000000000..07750757a26d
--- /dev/null
+++ b/pkgs/by-name/fr/framework-settings/package.nix
@@ -0,0 +1,89 @@
+{
+  callPackage,
+  cmake,
+  fetchFromGitHub,
+  kdePackages,
+  lib,
+  nix-update-script,
+  qt6,
+  stdenv,
+
+  withGui ? true,
+  withKcm ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "framework-settings";
+  version = "1.0.0";
+  dontWrapQtApps = !withGui;
+
+  src = fetchFromGitHub {
+    owner = "flamingspaz";
+    repo = "framework-settings";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HreJQwrk1g6KpA6NTeIEph6ijHNd3jqov1wV2Vb7uh8=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ (lib.optional withGui qt6.wrapQtAppsHook)
+  ++ (lib.optional (withGui || withKcm) kdePackages.extra-cmake-modules);
+
+  buildInputs =
+    with qt6;
+    [
+      qtbase
+      qtdeclarative
+    ]
+    ++ (lib.optionals (withGui || withKcm) (
+      with kdePackages;
+      [
+        ki18n
+      ]
+    ))
+    ++ (lib.optionals withGui (
+      with kdePackages;
+      [
+        kirigami
+      ]
+    ))
+    ++ (lib.optionals withKcm (
+      with kdePackages;
+      [
+        kcoreaddons
+        kcmutils
+      ]
+    ));
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_GUI" withGui)
+    (lib.cmakeBool "BUILD_KCM" withKcm)
+    (lib.cmakeBool "BUILD_DAEMON" false)
+    (lib.cmakeFeature "DAEMON_PATH" (lib.getExe finalAttrs.passthru.daemon))
+    (lib.cmakeBool "KDE_INSTALL_USE_QT_SYS_PATHS" true)
+  ];
+
+  passthru = {
+    daemon = callPackage ./frameworkd.nix { inherit (finalAttrs) src version; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "daemon"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Framework Laptop settings GUI, KDE module, and system service";
+    homepage = "https://github.com/flamingspaz/framework-settings";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  }
+  // lib.optionalAttrs withGui {
+    mainProgram = "framework-settings";
+  };
+})
