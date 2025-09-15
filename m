From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kvazaar: enable doCheck
Date: Mon, 15 Sep 2025 15:17:37 +0000
Message-ID: <443186.patch.1f675f274494@nixpkgs.nixlore.dev>
In-Reply-To: <443186@nixpkgs.nixlore.dev>
References: <443186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443186/commits/1f675f274494393f5007b2367ed21c7c2bc5aa03
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvazaar/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/kv/kvazaar/package.nix b/pkgs/by-name/kv/kvazaar/package.nix
index dae5ad8d19cf..c6eb811852fc 100644
--- a/pkgs/by-name/kv/kvazaar/package.nix
+++ b/pkgs/by-name/kv/kvazaar/package.nix
@@ -5,6 +5,9 @@
   gitUpdater,
   testers,
   cmake,
+  libtool,
+  ffmpeg-headless,
+  hm,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,10 +24,19 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/ultravideo/kvazaar/pull/426
   postPatch = ''
     substituteInPlace CMakeLists.txt --replace-fail 'NOT LINUX' 'NOT LINUX AND NOT BSD'
+
+    substituteInPlace tests/util.sh --replace-fail '../libtool' '${lib.getExe libtool}'
+    substituteInPlace tests/util.sh --replace-fail 'TAppDecoderStatic' '${lib.getExe' hm "TAppDecoder"}'
+
+    chmod +x tests/util.sh
   '';
 
   nativeBuildInputs = [ cmake ];
 
+  nativeCheckInputs = [
+    ffmpeg-headless
+  ];
+
   outputs = [
     "out"
     "lib"
@@ -32,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
