From: "Marcelo Zabani" <mzabani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codd: 0.1.6 -> 0.1.8
Date: Tue, 17 Mar 2026 20:02:20 +0000
Message-ID: <500814.patch.6550ce2980b7@nixpkgs.nixlore.dev>
In-Reply-To: <500814@nixpkgs.nixlore.dev>
References: <500814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500814/commits/6550ce2980b78abdaa19a8ae74f5776c25cfca74
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codd/generated.nix | 3 ++-
 pkgs/by-name/co/codd/package.nix   | 6 +++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codd/generated.nix b/pkgs/by-name/co/codd/generated.nix
index 142bb4f2baf0..a1c30784a9ef 100644
--- a/pkgs/by-name/co/codd/generated.nix
+++ b/pkgs/by-name/co/codd/generated.nix
@@ -41,7 +41,7 @@
 }:
 mkDerivation {
   pname = "codd";
-  version = "0.1.6";
+  version = "0.1.8";
   src = ./.;
   isLibrary = true;
   isExecutable = true;
@@ -72,6 +72,7 @@ mkDerivation {
     unliftio
     unliftio-core
     unordered-containers
+    uuid
     vector
   ];
   executableHaskellDepends = [
diff --git a/pkgs/by-name/co/codd/package.nix b/pkgs/by-name/co/codd/package.nix
index a46f90429f8d..6550090382b8 100644
--- a/pkgs/by-name/co/codd/package.nix
+++ b/pkgs/by-name/co/codd/package.nix
@@ -14,18 +14,18 @@
 ##############
 
 let
-  # Haxl has relatively tight version requirements and is thus often marked as broken.
+  # Haxl has relatively tight version requirements and is often marked as broken.
   haxlJailbroken = haskell.lib.markUnbroken (haskell.lib.doJailbreak haskellPackages.haxl);
 
   generated = haskellPackages.callPackage ./generated.nix { haxl = haxlJailbroken; };
 
   derivationWithVersion = haskell.lib.compose.overrideCabal rec {
-    version = "0.1.6";
+    version = "0.1.8";
     src = fetchFromGitHub {
       owner = "mzabani";
       repo = "codd";
       tag = "v${version}";
-      hash = "sha256-KdZCL09TERy/PolQyYYykEbPtG5yhxrLZSSo9n6p2WE=";
+      hash = "sha256-7MKlR3oepOwlBwiEpzz3NFepEYGqROT5RrYoe/vvBKM=";
     };
 
     # We only run codd's tests that don't require postgresql nor strace. We need to support unix sockets in codd's test suite
