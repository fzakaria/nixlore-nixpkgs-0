From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3.pkgs.rich-tables: switch to GitHub
Date: Sun, 19 Apr 2026 12:36:09 +0000
Message-ID: <511378.patch.259101b58dbc@nixpkgs.nixlore.dev>
In-Reply-To: <511378@nixpkgs.nixlore.dev>
References: <511378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511378/commits/259101b58dbc5d4b69beab747622190d25d7d4cd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rich-tables/default.nix            | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rich-tables/default.nix b/pkgs/development/python-modules/rich-tables/default.nix
index bde88d71f265..78544f2c8643 100644
--- a/pkgs/development/python-modules/rich-tables/default.nix
+++ b/pkgs/development/python-modules/rich-tables/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   poetry-core,
@@ -23,10 +23,11 @@ buildPythonPackage (finalAttrs: {
   version = "0.8.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "rich_tables";
-    inherit (finalAttrs) version;
-    hash = "sha256-MN8QH6kLyogbcQ0VE9U034cwSFnaFDB2/Rnvy1DYyl4=";
+  src = fetchFromGitHub {
+    owner = "snejus";
+    repo = "rich-tables";
+    tag = finalAttrs.version;
+    hash = "sha256-rqzqquVs0zWcAmwmsmw7BLgeyXpzFI6pAhY+K1l/fL4=";
   };
 
   build-system = [
