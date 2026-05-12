From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chkcrontab: inline with usage
Date: Tue, 12 May 2026 23:10:29 +0000
Message-ID: <519580.patch.b6595a154173@nixpkgs.nixlore.dev>
In-Reply-To: <519580@nixpkgs.nixlore.dev>
References: <519580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519580/commits/b6595a154173206ea04ecc8211b0eb1a45b8eeb5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chkcrontab/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chkcrontab/package.nix b/pkgs/by-name/ch/chkcrontab/package.nix
index 55445ae320a3..04b8a2c8bc45 100644
--- a/pkgs/by-name/ch/chkcrontab/package.nix
+++ b/pkgs/by-name/ch/chkcrontab/package.nix
@@ -1,12 +1,10 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
 }:
 
-with python3.pkgs;
-
-buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "chkcrontab";
   version = "1.7";
   pyproject = true;
@@ -22,7 +20,7 @@ buildPythonApplication (finalAttrs: {
       --replace-fail "'doc/chkcrontab.1'" ""
   '';
 
-  build-system = [ setuptools ];
+  build-system = [ python3Packages.setuptools ];
 
   meta = {
     description = "Tool to detect crontab errors";
