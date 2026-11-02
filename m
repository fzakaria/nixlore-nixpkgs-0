From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factor: add upstream patch for shebangs
Date: Mon, 02 Nov 2026 19:29:04 +0000
Message-ID: <582369.patch.2aa53ce0eda4@nixpkgs.nixlore.dev>
In-Reply-To: <582369@nixpkgs.nixlore.dev>
References: <582369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582369/commits/2aa53ce0eda4650147b02a71a441d29d2b5644cf
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s been merged into the default branch & would make it to the next
release, but it’s a blocker for me doing some one-off nix-shell-based
scripts now. Factor could be an okay replacement to Python/Ruby for many
tasks — especially with its massive library.
---
 pkgs/development/compilers/factor-lang/0.102.nix  | 15 ++++++++++++++-
 .../compilers/factor-lang/unwrapped.nix           |  4 +++-
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/factor-lang/0.102.nix b/pkgs/development/compilers/factor-lang/0.102.nix
index cd64c42b62ef..17d8b99e7ae2 100644
--- a/pkgs/development/compilers/factor-lang/0.102.nix
+++ b/pkgs/development/compilers/factor-lang/0.102.nix
@@ -1,4 +1,9 @@
-{ callPackage, fetchurl, ... }@args:
+{
+  callPackage,
+  fetchurl,
+  fetchpatch2,
+  ...
+}@args:
 
 callPackage ./unwrapped.nix (
   rec {
@@ -7,9 +12,17 @@ callPackage ./unwrapped.nix (
       url = "https://downloads.factorcode.org/releases/${version}/factor-src-${version}.zip";
       hash = "sha256-bQDrq9sYWkCiUlELze0zGgW56DMMXckKGBpjVaMuOrU=";
     };
+    patches = [
+      # enables multi-line shebangs for nix-shell
+      (fetchpatch2 {
+        url = "https://github.com/factor/factor/commit/340ab9de8345e6e25dacb11fbfe07d78d3840f36.patch";
+        hash = "sha256-zOSfGQA68YxxvuFf+4xKew40GTRCsMOlXCgHNvob+RM=";
+      })
+    ];
   }
   // (builtins.removeAttrs args [
     "callPackage"
     "fetchurl"
+    "fetchpatch2"
   ])
 )
diff --git a/pkgs/development/compilers/factor-lang/unwrapped.nix b/pkgs/development/compilers/factor-lang/unwrapped.nix
index 1f5955ae86a5..fb060a3716a6 100644
--- a/pkgs/development/compilers/factor-lang/unwrapped.nix
+++ b/pkgs/development/compilers/factor-lang/unwrapped.nix
@@ -11,6 +11,7 @@
   # Version-specific attributes
   version,
   src,
+  patches ? [ ],
 }:
 
 let
@@ -45,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
         # Avoid using /sbin/ldconfig
         ./ld.so.cache-from-env-0.102.patch
       ]
-  );
+  )
+  ++ patches;
 
   nativeBuildInputs = [
     git
