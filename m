From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] c-blosc2: skip tests with zfp override
Date: Wed, 11 Nov 2026 11:49:59 +0000
Message-ID: <586685.patch.c1281cf0d5ed@nixpkgs.nixlore.dev>
In-Reply-To: <586685@nixpkgs.nixlore.dev>
References: <586685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586685/commits/c1281cf0d5ed75203d4b100f1114cebbdc3a6f36
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/c-/c-blosc2/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index 3e20d8b61e33..b96a15785e36 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   testers,
+  ctestCheckHook,
 
   static ? stdenv.hostPlatform.isStatic,
 
@@ -56,6 +57,16 @@ stdenv.mkDerivation (finalAttrs: {
   # possibly https://github.com/Blosc/c-blosc2/issues/432
   enableParallelChecking = false;
 
+  # FIXME: This syntax was added to avoid unncessary rebuilds
+  # Can use `lib.optionals` instead, during next bump of c-blosc2
+  ${if (zfp.passthru.bitStreamWordSize != 64) then "disabledTests" else null} = [
+    # This test only supports the default 64-bit bitstream word of zfp
+    "test_plugin_test_zfp_rate_getitem_cells"
+  ];
+  ${if (zfp.passthru.bitStreamWordSize != 64) then "nativeCheckInputs" else null} = [
+    ctestCheckHook
+  ];
+
   passthru.tests = {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     cmake-config = testers.hasCmakeConfigModules {
