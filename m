From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pre-commit: drop julia dependency
Date: Sun, 20 Jul 2025 06:53:32 +0000
Message-ID: <426843.patch.bd38606d81f8@nixpkgs.nixlore.dev>
In-Reply-To: <426843@nixpkgs.nixlore.dev>
References: <426843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426843/commits/bd38606d81f8d53278bbbee804f894b33ceab219
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We skip all the julia tests anyway, so this has no reason to be here.
---
 pkgs/by-name/pr/pre-commit/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 0910b550be66..e520d860173a 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -3,8 +3,6 @@
   stdenv,
   python3Packages,
   fetchFromGitHub,
-  julia,
-  julia-bin,
 
   # tests
   cabal-install,
@@ -25,7 +23,6 @@
 
 let
   i686Linux = stdenv.buildPlatform.system == "i686-linux";
-  julia' = if lib.meta.availableOn stdenv.hostPlatform julia then julia else julia-bin;
 in
 python3Packages.buildPythonApplication rec {
   pname = "pre-commit";
@@ -64,7 +61,6 @@ python3Packages.buildPythonApplication rec {
       cargo
       gitMinimal
       go
-      julia'
       perl
       versionCheckHook
       writableTmpDirAsHomeHook
