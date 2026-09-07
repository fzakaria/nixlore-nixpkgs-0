From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.diskcache: migrate to pyproject
Date: Mon, 07 Sep 2026 11:58:19 +0000
Message-ID: <560862.patch.fbec3772293f@nixpkgs.nixlore.dev>
In-Reply-To: <560862@nixpkgs.nixlore.dev>
References: <560862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560862/commits/fbec3772293f3b9742bd3c9ce2007ac07b6f014c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/diskcache/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/diskcache/default.nix b/pkgs/development/python-modules/diskcache/default.nix
index 0e6050c4da79..7d31493d5543 100644
--- a/pkgs/development/python-modules/diskcache/default.nix
+++ b/pkgs/development/python-modules/diskcache/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytest-cov-stub,
   pytest-django,
   pytest-xdist,
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "diskcache";
   version = "5.6.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "grantjenks";
@@ -21,6 +22,8 @@ buildPythonPackage rec {
     hash = "sha256-1cDpdf+rLaG14TDd1wEHAiYXb69NFTFeOHD1Ib1oOVY=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     pytest-cov-stub
     pytest-django
