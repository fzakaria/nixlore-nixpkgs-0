From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dart.hotkey_manager_linux: init
Date: Tue, 23 Sep 2025 08:31:05 +0000
Message-ID: <445455.patch.4349f1b9a90c@nixpkgs.nixlore.dev>
In-Reply-To: <445455@nixpkgs.nixlore.dev>
References: <445455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445455/commits/4349f1b9a90c3f37f46f27494bec4f2988b24c6e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/default.nix  |  1 +
 .../hotkey_manager_linux/default.nix          | 27 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/hotkey_manager_linux/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index c19832506b78..16e70b9ec0ba 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -7,6 +7,7 @@
   flutter_vodozemac = callPackage ./flutter_vodozemac { };
   flutter_volume_controller = callPackage ./flutter_volume_controller { };
   handy_window = callPackage ./handy-window { };
+  hotkey_manager_linux = callPackage ./hotkey_manager_linux { };
   matrix = callPackage ./matrix { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
   olm = callPackage ./olm { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/hotkey_manager_linux/default.nix b/pkgs/development/compilers/dart/package-source-builders/hotkey_manager_linux/default.nix
new file mode 100644
index 000000000000..51b2d8d69847
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/hotkey_manager_linux/default.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+}:
+
+{ version, src, ... }:
+
+stdenv.mkDerivation {
+  pname = "hotkey_manager_linux";
+  inherit version src;
+  inherit (src) passthru;
+
+  postPatch = ''
+    pushd ${src.passthru.packageRoot}
+    substituteInPlace linux/hotkey_manager_linux_plugin.cc \
+      --replace-fail "const char* identifier;" "const char* identifier = nullptr;" \
+      --replace-fail "const char* keystring;" "const char* keystring = nullptr;"
+    popd
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp --recursive . "$out"
+
+    runHook postInstall
+  '';
+}
