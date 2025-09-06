From: "Mihai Fufezan" <fufexan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] linux-enable-ir-emitter: init at 6.1.1
Date: Sat, 06 Sep 2025 09:14:47 +0000
Message-ID: <440630.patch.beaafbb74d01@nixpkgs.nixlore.dev>
In-Reply-To: <440630@nixpkgs.nixlore.dev>
References: <440630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440630/commits/beaafbb74d010048b60729cf25467c80de9cf5cd
X-GitHub-Login: Boom-Hacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/linux-enable-ir-emitter/dirs.patch     | 48 +++++++++++++
 .../li/linux-enable-ir-emitter/package.nix    | 67 +++++++++++++++++++
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/li/linux-enable-ir-emitter/dirs.patch
 create mode 100644 pkgs/by-name/li/linux-enable-ir-emitter/package.nix

diff --git a/pkgs/by-name/li/linux-enable-ir-emitter/dirs.patch b/pkgs/by-name/li/linux-enable-ir-emitter/dirs.patch
new file mode 100644
index 000000000000..206fff896d2a
--- /dev/null
+++ b/pkgs/by-name/li/linux-enable-ir-emitter/dirs.patch
@@ -0,0 +1,48 @@
+diff --git a/meson.build b/meson.build
+index d265530..c125dca 100644
+--- a/meson.build
++++ b/meson.build
+@@ -46,8 +46,15 @@ endif
+ ############
+ # Variable #
+ ############
+-config_dir = get_option('sysconfdir') / meson.project_name()
+-log_dir = get_option('localstatedir') / 'log' / meson.project_name()
++config_dir = get_option('config_dir') / meson.project_name()
++log_dir = get_option('log_dir') / meson.project_name()
++cfg_data = configuration_data(
++    {
++        'version': meson.project_version(),
++        'configdir': config_dir,
++        'log_file': log_dir / meson.project_name() + '.log',
++    },
++)
+ 
+ #####################
+ # Executable + Test #
+@@ -57,8 +64,12 @@ subdir('src')
+ ################
+ # Config + Log #
+ ################
+-install_emptydir(config_dir)
+-install_emptydir(log_dir)
++if get_option('create_config_dir')
++    install_emptydir(config_dir)
++endif
++if get_option('create_log_dir')
++    install_emptydir(log_dir)
++endif
+ 
+ ####################
+ # Shell completion #
+diff --git a/meson_options.txt b/meson_options.txt
+index 8a4d3f3..f836087 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -1,2 +1,6 @@
+ option('boot_service', type : 'combo', choices : ['systemd', 'openrc'], value : 'systemd')
+ option('tests', type : 'boolean', value : false)
++option('config_dir', type : 'string', value : '/var/lib')
++option('log_dir', type : 'string', value : '/var/log')
++option('create_config_dir', type : 'boolean', value : true)
++option('create_log_dir', type : 'boolean', value : true)
diff --git a/pkgs/by-name/li/linux-enable-ir-emitter/package.nix b/pkgs/by-name/li/linux-enable-ir-emitter/package.nix
new file mode 100644
index 000000000000..4b9c47a7d1d0
--- /dev/null
+++ b/pkgs/by-name/li/linux-enable-ir-emitter/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  argparse,
+  gtk3,
+  opencv,
+  spdlog,
+  usbutils,
+  yaml-cpp,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linux-enable-ir-emitter";
+  version = "6.1.1";
+
+  src = fetchFromGitHub {
+    owner = "EmixamPP";
+    repo = "linux-enable-ir-emitter";
+    rev = finalAttrs.version;
+    hash = "sha256-Pi+PnhuvYXJEScMBhWDlo22iOlWpNFW0Q0OVjRkGpww=";
+  };
+
+  patches = [
+    # Allows configuring config/log directories and whether to create them
+    ./dirs.patch
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    argparse
+    gtk3
+    spdlog
+    usbutils
+    yaml-cpp
+    (opencv.override { enableGtk3 = true; })
+  ];
+
+  mesonFlags = lib.lists.flatten [
+    (lib.attrsets.mapAttrsToList lib.strings.mesonOption {
+      "config_dir" = "/var/lib";
+      "log_dir" = "/var/log";
+    })
+    (lib.attrsets.mapAttrsToList lib.strings.mesonBool {
+      "create_config_dir" = false;
+      "create_log_dir" = false;
+    })
+  ];
+
+  meta = {
+    description = "Provides support for infrared cameras that are not directly enabled out-of-the box";
+    homepage = "https://github.com/EmixamPP/linux-enable-ir-emitter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fufexan ];
+    mainProgram = "linux-enable-ir-emitter";
+    platforms = lib.platforms.linux;
+  };
+})
