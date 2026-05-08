From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/39] alerta: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:47 +0000
Message-ID: <518115.patch.c0675383e427@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/c0675383e427522633e0c2864791b43a859cce89
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alerta/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/al/alerta/package.nix b/pkgs/by-name/al/alerta/package.nix
index 807cff91afe5..c1a59b6ec497 100644
--- a/pkgs/by-name/al/alerta/package.nix
+++ b/pkgs/by-name/al/alerta/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "alerta";
   version = "8.5.3";
   pyproject = true;
@@ -14,9 +14,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-ePvT2icsgv+io5aDDUr1Zhfodm4wlqh/iqXtNkFhS10=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     click
     requests
     requests-hawk
@@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "alertaclient" ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     requests-mock
   ];
