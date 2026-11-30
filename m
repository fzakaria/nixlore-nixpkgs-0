From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] iperf2: add enableProfessional option
Date: Mon, 30 Nov 2026 04:52:24 +0000
Message-ID: <595380.patch.d8901f199266@nixpkgs.nixlore.dev>
In-Reply-To: <595380@nixpkgs.nixlore.dev>
References: <595380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595380/commits/d8901f199266a634c732daaeb5412ea5c31b7b7b
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, Claude Fable 5.2)
Assisted-by: GLM 5.3 (review)
---
 pkgs/by-name/ip/iperf2/package.nix | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ip/iperf2/package.nix b/pkgs/by-name/ip/iperf2/package.nix
index e2b1a6b40c07..365ba4fb2b34 100644
--- a/pkgs/by-name/ip/iperf2/package.nix
+++ b/pkgs/by-name/ip/iperf2/package.nix
@@ -4,6 +4,8 @@
   fetchurl,
   versionCheckHook,
   pkgsCross,
+  # Professional edition: server-side --permit-key access control and UDP L4S.
+  enableProfessional ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +28,17 @@ stdenv.mkDerivation (finalAttrs: {
     ./permit-key-reload.patch
   ];
 
-  configureFlags = [ "--enable-fastsampling" ];
+  # The professional edition puts the build user in its version string, and
+  # that differs between Darwin builders.
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail '`whoami 2>/dev/null || id -un 2>/dev/null`' 'nixbld'
+  '';
+
+  configureFlags = [
+    "--enable-fastsampling"
+    (lib.enableFeature enableProfessional "professional")
+  ];
 
   makeFlags = [ "AR:=$(AR)" ];
 
@@ -38,15 +50,22 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.tests = {
-    cross-aarch64 = pkgsCross.aarch64-multiplatform.iperf2;
+  passthru = {
+    professional = enableProfessional;
+    tests = {
+      cross-aarch64 = pkgsCross.aarch64-multiplatform.iperf2;
+    };
   };
 
   meta = {
     homepage = "https://sourceforge.net/projects/iperf2/";
     description = "Tool to measure IP bandwidth using UDP or TCP";
     platforms = lib.platforms.unix;
-    license = lib.licenses.ncsa;
+    license = [
+      lib.licenses.ncsa
+    ]
+    # src/prague_cc.cpp, for UDP L4S
+    ++ lib.optional enableProfessional lib.licenses.asl20;
     mainProgram = "iperf2";
     maintainers = with lib.maintainers; [ randomizedcoder ];
 
