From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/39] apkleaks: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:54 +0000
Message-ID: <518115.patch.e7ff15e85a0a@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/e7ff15e85a0a04d201cd27f009d3464b1f31f7b5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apkleaks/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/apkleaks/package.nix b/pkgs/by-name/ap/apkleaks/package.nix
index d3b8084c740d..69a2b34ffb65 100644
--- a/pkgs/by-name/ap/apkleaks/package.nix
+++ b/pkgs/by-name/ap/apkleaks/package.nix
@@ -2,10 +2,10 @@
   lib,
   fetchFromGitHub,
   jadx,
-  python3,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "apkleaks";
   version = "2.6.3";
   pyproject = true;
@@ -17,9 +17,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-8P4LZsyq0mSVdE6QhnW3QaaA3UAg4UDBS3jSg7Kg/oY=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     jadx
     pyaxmlparser
     setuptools
