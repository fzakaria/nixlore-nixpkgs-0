From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wox: fix hotkey-manager-linux's build failure with Clang 21
Date: Tue, 21 Oct 2025 09:52:24 +0000
Message-ID: <454152.patch.50f4491e97de@nixpkgs.nixlore.dev>
In-Reply-To: <454152@nixpkgs.nixlore.dev>
References: <454152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454152/commits/50f4491e97de309b4c4e6fc492114902bf50fec9
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/default.nix  |  1 +
 ...0001-fix-build-failure-with-Clang-21.patch | 34 ++++++++++++++++
 .../hotkey-manager-linux/default.nix          | 40 +++++++++++++++++++
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/hotkey-manager-linux/0001-fix-build-failure-with-Clang-21.patch
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/hotkey-manager-linux/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index c19832506b78..b2b7b978c7ac 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -6,6 +6,7 @@
   flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
   flutter_vodozemac = callPackage ./flutter_vodozemac { };
   flutter_volume_controller = callPackage ./flutter_volume_controller { };
+  hotkey_manager_linux = callPackage ./hotkey-manager-linux { };
   handy_window = callPackage ./handy-window { };
   matrix = callPackage ./matrix { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/hotkey-manager-linux/0001-fix-build-failure-with-Clang-21.patch b/pkgs/development/compilers/dart/package-source-builders/hotkey-manager-linux/0001-fix-build-failure-with-Clang-21.patch
new file mode 100644
index 000000000000..7b151ed3eb92
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/hotkey-manager-linux/0001-fix-build-failure-with-Clang-21.patch
@@ -0,0 +1,34 @@
+From 1b31e3ca4ab017ee72f54a7065b2073a88403d61 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Gutyina=20Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
+Date: Tue, 21 Oct 2025 11:19:13 +0200
+Subject: [PATCH] fix: build failure with Clang 21
+
+---
+ .../hotkey_manager_linux/linux/hotkey_manager_linux_plugin.cc | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/packages/hotkey_manager_linux/linux/hotkey_manager_linux_plugin.cc b/packages/hotkey_manager_linux/linux/hotkey_manager_linux_plugin.cc
+index 74fabe2..72b962b 100644
+--- a/packages/hotkey_manager_linux/linux/hotkey_manager_linux_plugin.cc
++++ b/packages/hotkey_manager_linux/linux/hotkey_manager_linux_plugin.cc
+@@ -32,7 +32,7 @@ G_DEFINE_TYPE(HotkeyManagerLinuxPlugin,
+               g_object_get_type())
+ 
+ void handle_key_down(const char* keystring, void* user_data) {
+-  const char* identifier;
++  const char* identifier = "";
+ 
+   std::string val = keystring;
+   auto result = std::find_if(hotkey_id_map.begin(), hotkey_id_map.end(),
+@@ -103,7 +103,7 @@ static FlMethodResponse* hkm_unregister(_HotkeyManagerLinuxPlugin* self,
+                                         FlValue* args) {
+   const char* identifier =
+       fl_value_get_string(fl_value_lookup_string(args, "identifier"));
+-  const char* keystring;
++  const char* keystring = "";
+ 
+   std::string val = identifier;
+   auto result = std::find_if(hotkey_id_map.begin(), hotkey_id_map.end(),
+-- 
+2.51.0
+
diff --git a/pkgs/development/compilers/dart/package-source-builders/hotkey-manager-linux/default.nix b/pkgs/development/compilers/dart/package-source-builders/hotkey-manager-linux/default.nix
new file mode 100644
index 000000000000..036512e352a7
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/hotkey-manager-linux/default.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+}:
+
+{ version, src, ... }:
+
+stdenv.mkDerivation {
+  pname = "hotkey-manager-linux";
+  inherit version src;
+  inherit (src) passthru;
+
+  prePatch = ''
+    # from a package like multipass, we get a src with the root hotkey_manager repo and need to cd into the linux package to apply the patch
+    # but from a package like wox, we get a src with the linux package already, I'm not sure why
+    if [[ -d packages/hotkey_manager_linux ]]; then
+      WAS_ROOT_DIRECTORY=1
+      pushd packages/hotkey_manager_linux
+    fi
+  '';
+
+  patches = [
+    ./0001-fix-build-failure-with-Clang-21.patch
+  ];
+
+  postPatch = ''
+    if [[ WAS_ROOT_DIRECTORY -eq 1 ]]; then
+      popd
+    fi
+  '';
+
+  patchFlags = [ "-p3" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . $out
+
+    runHook postInstall
+  '';
+}
