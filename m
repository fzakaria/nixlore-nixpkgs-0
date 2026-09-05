From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calcure: 3.3 -> 3.4
Date: Sat, 05 Sep 2026 12:39:10 +0000
Message-ID: <560202.patch.96a4fb42953a@nixpkgs.nixlore.dev>
In-Reply-To: <560202@nixpkgs.nixlore.dev>
References: <560202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560202/commits/96a4fb42953a7e1d40ac9214ea772a058c0a7ea6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calcure/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/calcure/package.nix b/pkgs/by-name/ca/calcure/package.nix
index 6486668bbe8b..63dd8cb84f9f 100644
--- a/pkgs/by-name/ca/calcure/package.nix
+++ b/pkgs/by-name/ca/calcure/package.nix
@@ -6,25 +6,23 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "calcure";
-  version = "3.3";
+  version = "3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anufrievroman";
     repo = "calcure";
     tag = finalAttrs.version;
-    hash = "sha256-c5CeQ7pKsWGqnvhK6wInUcauG23IS2L4WhthoB9BcGY=";
+    hash = "sha256-mKSM0+Ne/Loj2DnPHyitGiQpd8l72pB9/SgBT2oTb7g=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
+  build-system = with python3.pkgs; [
     setuptools
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     holidays
     icalendar
-    jdatetime
-    taskw
   ];
 
   pythonImportsCheck = [
