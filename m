From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] csv2md: migration to pyproject
Date: Wed, 20 May 2026 20:09:17 +0000
Message-ID: <522360.patch.6f98f170ab67@nixpkgs.nixlore.dev>
In-Reply-To: <522360@nixpkgs.nixlore.dev>
References: <522360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522360/commits/6f98f170ab673159eff5148f1da30327a692a2f9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/csv2md/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/csv2md/default.nix b/pkgs/development/python-modules/csv2md/default.nix
index 15c0ad1029c1..b255d200771a 100644
--- a/pkgs/development/python-modules/csv2md/default.nix
+++ b/pkgs/development/python-modules/csv2md/default.nix
@@ -2,12 +2,13 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "csv2md";
   version = "1.6.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lzakharov";
@@ -16,6 +17,8 @@ buildPythonPackage rec {
     hash = "sha256-51MCeM/zfjYMhB8Ryt1RMevEwszAzgYrJsyViEIOYVY=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "csv2md" ];
 
   meta = {
