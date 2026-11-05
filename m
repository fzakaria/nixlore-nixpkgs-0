From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goupile: switch to reproducible 'Fast' profile
Date: Thu, 05 Nov 2026 10:22:03 +0000
Message-ID: <583555.patch.6a7055420b5f@nixpkgs.nixlore.dev>
In-Reply-To: <583555@nixpkgs.nixlore.dev>
References: <583555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583555/commits/6a7055420b5f2fe50afe19c02b0a4e7a4426ed3f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/go/goupile/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/go/goupile/package.nix b/pkgs/by-name/go/goupile/package.nix
index 5480a23d18ba..aae48b60c452 100644
--- a/pkgs/by-name/go/goupile/package.nix
+++ b/pkgs/by-name/go/goupile/package.nix
@@ -4,14 +4,14 @@
   versionCheckHook,
   installShellFiles,
 
-  stdenv,
   clangStdenv,
   llvmPackages,
   nixosTests,
 
   # https://goupile.org/en/build recommends a Paranoid build
-  # which is not bit by bit reproducible, whereas others are
-  profile ? "Paranoid",
+  # which is not bit by bit reproducible, whereas others are.
+  # In nixpkgs we decide to chose reproducibility.
+  profile ? "Fast",
 
   nix-update-script,
 }:
@@ -22,10 +22,7 @@ assert lib.assertOneOf "profile" profile [
   "Paranoid"
 ];
 
-let
-  stdenv' = if (profile == "Paranoid") then clangStdenv else stdenv;
-in
-stdenv'.mkDerivation (finalAttrs: {
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "goupile";
   version = "3.12.10";
 
@@ -39,8 +36,6 @@ stdenv'.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-  ]
-  ++ lib.optionals (profile == "Paranoid") [
     llvmPackages.bintools
   ];
 
