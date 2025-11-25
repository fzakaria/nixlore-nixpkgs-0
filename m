From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] added new package build sources
Date: Tue, 25 Nov 2025 18:48:57 +0000
Message-ID: <465019.patch.2a893d453646@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/2a893d4536467bbba88cc6117b0a7706a39e2f01
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/default.nix  |  2 +
 .../package-source-builders/fvp/default.nix   | 34 ++++++++++++++++
 .../default.nix                               | 40 +++++++++++++++++++
 3 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index 2f9d42b27b75..c286a4ee1e35 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -2,6 +2,7 @@
 
 {
   file_picker = callPackage ./file_picker { };
+  fvp = callPackage ./fvp { };
   flutter_discord_rpc = callPackage ./flutter_discord_rpc { };
   flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
   flutter_vodozemac = callPackage ./flutter_vodozemac { };
@@ -10,6 +11,7 @@
   hotkey_manager_linux = callPackage ./hotkey_manager_linux { };
   matrix = callPackage ./matrix { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
+  media_kit_libs_linux_donutware = callPackage ./media_kit_libs_linux_donutware { };
   olm = callPackage ./olm { };
   pdfrx = callPackage ./pdfrx { };
   printing = callPackage ./printing { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
new file mode 100644
index 000000000000..d9eafdac479a
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  fetchurl,
+}:
+
+{ version, src, ... }:
+
+let
+  # MDK SDK required by fvp plugin
+  mdk-sdk = fetchurl {
+    url = "https://sourceforge.net/projects/mdk-sdk/files/nightly/mdk-sdk-linux-x64.tar.xz";
+    hash = "sha256-eFfcMNgjns89BS3LxJ0Ts1qnaQLn92hrKxkXeAsJ1Z4=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "fvp";
+  inherit version src;
+  inherit (src) passthru;
+
+  postPatch = ''
+    # Pre-provision the MDK SDK by extracting it directly to avoid downloading during build
+    mkdir -p linux
+    tar -xf ${mdk-sdk} -C linux
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r ./* $out/
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
new file mode 100644
index 000000000000..913cf301bc82
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  fetchurl,
+}:
+
+{ version, src, ... }:
+
+let
+  # mimalloc required by media_kit_libs_linux
+  mimalloc = fetchurl {
+    url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v2.1.2.tar.gz";
+    hash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "media_kit_libs_linux";
+  inherit version src;
+  inherit (src) passthru;
+
+  # Patch CMakeLists.txt to use our pre-downloaded mimalloc instead of downloading it
+  postPatch = ''
+    # Replace the download_and_verify call with a copy command using sed
+    sed -i '/download_and_verify(/,/)/{
+      /download_and_verify(/c\  execute_process(COMMAND ''${CMAKE_COMMAND} -E copy ${mimalloc} ''${MIMALLOC_ARCHIVE})
+      /MIMALLOC_URL/d
+      /MIMALLOC_MD5/d
+      /MIMALLOC_ARCHIVE/d
+      /^  )$/d
+    }' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r ./* $out/
+
+    runHook postInstall
+  '';
+}
