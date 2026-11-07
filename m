From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] aws-lc: disable tests for symbol build
Date: Sat, 07 Nov 2026 14:11:14 +0000
Message-ID: <584503.patch.d53ad9054ae1@nixpkgs.nixlore.dev>
In-Reply-To: <584503@nixpkgs.nixlore.dev>
References: <584503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584503/commits/d53ad9054ae1ed586c6d63a76427b11070d07397
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building and running tests is the large majority of the absolute build
time for aws-lc. for the throwaway build we use only to get the list of
symbols in lib{crypto,ssl}.so, there's no need to have tests.
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 522f6e7ad577..1c8fc7d15e13 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -13,6 +13,7 @@
   aws-lc,
   writableTmpDirAsHomeHook,
   runCommand,
+  enableTests ? true,
   useSharedLibraries ? !stdenv.hostPlatform.isStatic,
   withRustBindings ? true,
   symbolPrefix ? "AWS_LC",
@@ -22,6 +23,7 @@
 
 let
   aws-lc' = aws-lc.override {
+    enableTests = false;
     useSharedLibraries = false;
     symbolPrefix = null;
   };
@@ -111,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "BORINGSSL_PREFIX_SYMBOLS" (toString symbols))
   ];
 
-  doCheck = true;
+  doCheck = enableTests;
   checkTarget = "run_tests";
 
   postInstall = ''
