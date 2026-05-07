From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk_6_0: Fix build on powerpc64
Date: Thu, 07 May 2026 17:01:25 +0000
Message-ID: <517759.patch.179eb00e1825@nixpkgs.nixlore.dev>
In-Reply-To: <517759@nixpkgs.nixlore.dev>
References: <517759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517759/commits/179eb00e18253ba96cd1a44b19abbdfe8189bac4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index e0bc6063b033..e51db26323cd 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -255,6 +255,15 @@ clangStdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/doc" "$devdoc"
   '';
 
+  env = {
+    # On powerpc64, clang seems to indicate target support for AltiVec SIMD extension by default (GCC requires explicit opt-in).
+    # WTF includes some libraries that try to use AltiVec & VSX when available, but they throw up issues on AltiVec without VSX. :(
+    # Explicitly tell clang to not expose AltiVec support. Fixes FTBFS, and matches target baseline.
+    NIX_CFLAGS_COMPILE = lib.optionalString (
+      clangStdenv.hostPlatform.isPower64 && clangStdenv.hostPlatform.isBigEndian
+    ) "-mno-altivec";
+  };
+
   requiredSystemFeatures = [ "big-parallel" ];
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
