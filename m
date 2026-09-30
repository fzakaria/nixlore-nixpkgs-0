From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sccmhunter: add python313 support
Date: Wed, 30 Sep 2026 08:56:06 +0000
Message-ID: <568542.patch.d4bee51816c1@nixpkgs.nixlore.dev>
In-Reply-To: <568542@nixpkgs.nixlore.dev>
References: <568542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568542/commits/d4bee51816c11db1370a1d04fb3ade42b88a59b0
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccmhunter/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
index fca62c6e2832..c51e800443aa 100644
--- a/pkgs/by-name/sc/sccmhunter/package.nix
+++ b/pkgs/by-name/sc/sccmhunter/package.nix
@@ -1,11 +1,9 @@
 {
   lib,
   fetchFromGitHub,
-  # Pinned to Python 3.12 because future-1.0.0 is not supported for Python 3.13:
-  # error: future-1.0.0 not supported for interpreter python3.13
-  python312Packages,
+  python3Packages,
 }:
-python312Packages.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sccmhunter";
   version = "2.0.0";
   pyproject = true;
@@ -17,11 +15,11 @@ python312Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-aWZx5KfsuhyT08OmYFHKVO8Sr9g5WHXpKLpijo2TAPI=";
   };
 
-  build-system = with python312Packages; [
+  build-system = with python3Packages; [
     setuptools
   ];
 
-  dependencies = with python312Packages; [
+  dependencies = with python3Packages; [
     cmd2
     cryptography
     impacket
