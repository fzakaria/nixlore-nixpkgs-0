From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] positron-bin: 2026.08.2-4 -> 2026.09.1-2
Date: Wed, 16 Sep 2026 02:23:09 +0000
Message-ID: <563751.patch.aad41b76eacf@nixpkgs.nixlore.dev>
In-Reply-To: <563751@nixpkgs.nixlore.dev>
References: <563751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563751/commits/aad41b76eacfe9af5158f0dc7c4c9bee6205b7e4
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron-bin/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 1de17268cfc3..bf12055b6c81 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -18,6 +18,7 @@
   patchelf,
   openssl,
   stdenv,
+  unixodbc,
   libxdamage,
   libxcomposite,
   libx11,
@@ -31,7 +32,7 @@
 }:
 let
   pname = "positron-bin";
-  version = "2026.08.2-4";
+  version = "2026.09.1-2";
 in
 stdenv.mkDerivation {
   dontFixup = stdenv.hostPlatform.isDarwin;
@@ -41,17 +42,17 @@ stdenv.mkDerivation {
     if stdenv.hostPlatform.isDarwin then
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/mac/arm64/Positron-${version}-arm64.dmg";
-        hash = "sha256-ocDWNEWiIfgLcFOTD6KqaqswRpQqf4dVqJe28lDYs9k=";
+        hash = "sha256-+QIAnlikidPkath2DayaWw6pkeT4A/a69W5AMiVha8s=";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/deb/arm64/Positron-${version}-arm64.deb";
-        hash = "sha256-EHZZYLGquikmhWYPjv7+I4f1ZkSvyI9Q6nRJXvgGBk0=";
+        hash = "sha256-k7A/KrXPJAkXsGlrijqmMyjyhrQroSLzbfmOyIVz8pI=";
       }
     else
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/deb/x86_64/Positron-${version}-x64.deb";
-        hash = "sha256-DmlFAr24drfuqWK22uPXfHvPIuvQrtq3Yl5hUgcY3Oo=";
+        hash = "sha256-IfqVmvaIR9uwwT89OthGZf8VbgryCoBGnEodXbAYIJs=";
       };
 
   buildInputs = [
@@ -77,6 +78,7 @@ stdenv.mkDerivation {
     libjpeg8
     pipewire
     libxtst
+    unixodbc
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     blas
@@ -93,6 +95,18 @@ stdenv.mkDerivation {
       _7zz
     ];
 
+  # Don't patch ONNX Runtime providers.
+  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [
+    "libcublas.so.12"
+    "libcublasLt.so.12"
+    "libcudart.so.12"
+    "libcudnn.so.9"
+    "libcufft.so.11"
+    "libcurand.so.10"
+    "libnvinfer.so.10"
+    "libnvonnxparser.so.10"
+  ];
+
   runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
     # Needed to fix the "Zygote could not fork" error.
     (lib.getLib systemd)
