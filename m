From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openshadinglanguage: move override to package.nix
Date: Sun, 01 Mar 2026 17:03:36 +0000
Message-ID: <495553.patch.291f0fddfab5@nixpkgs.nixlore.dev>
In-Reply-To: <495553@nixpkgs.nixlore.dev>
References: <495553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495553/commits/291f0fddfab548f2045cbb2cf4bb045c69ff8f7d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a step towards https://redirect.github.com/NixOS/nixpkgs/pull/483820,
which will help enable checking for additional by-name directories
(e.g. Python) in nixpkgs-vet.

For more information, please see https://redirect.github.com/NixOS/nixpkgs/pull/483859#issuecomment-3799768711.
---
 pkgs/by-name/op/openshadinglanguage/package.nix | 5 ++---
 pkgs/top-level/all-packages.nix                 | 6 ------
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index 7623cf177d69..8ed8c5319078 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -1,14 +1,12 @@
 {
   bison,
   boost,
-  clang,
   cmake,
   fetchFromGitHub,
   flex,
   lib,
-  libclang,
   libxml2,
-  llvm,
+  llvmPackages_19,
   openexr,
   openimageio,
   partio,
@@ -22,6 +20,7 @@
 
 let
   boost_static = boost.override { enableStatic = true; };
+  inherit (llvmPackages_19) clang libclang llvm;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openshadinglanguage";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87981ddfbf7b..53df1d8ed319 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3160,12 +3160,6 @@ with pkgs;
 
   update-systemd-resolved = callPackage ../tools/networking/openvpn/update-systemd-resolved.nix { };
 
-  openshadinglanguage = callPackage ../by-name/op/openshadinglanguage/package.nix {
-    libclang = llvmPackages_19.libclang;
-    clang = clang_19;
-    llvm = llvm_19;
-  };
-
   opentelemetry-collector = opentelemetry-collector-releases.otelcol;
   opentelemetry-collector-builder = callPackage ../tools/misc/opentelemetry-collector/builder.nix { };
   opentelemetry-collector-contrib = opentelemetry-collector-releases.otelcol-contrib;
