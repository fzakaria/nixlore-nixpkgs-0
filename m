From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.greatfet: 2025.0.0 -> 2026.0.0
Date: Sun, 07 Jun 2026 15:13:44 +0000
Message-ID: <529167.patch.d6461e376ff1@nixpkgs.nixlore.dev>
In-Reply-To: <529167@nixpkgs.nixlore.dev>
References: <529167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529167/commits/d6461e376ff1bf9603f5377a5c01c979fd9ec1d4
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dropped the `future` dependency in this release as part of
removing the remaining Python 2-3 migration imports.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/development/python-modules/greatfet/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/greatfet/default.nix b/pkgs/development/python-modules/greatfet/default.nix
index 7883daea7aa7..112b72a64a3e 100644
--- a/pkgs/development/python-modules/greatfet/default.nix
+++ b/pkgs/development/python-modules/greatfet/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   cmsis-svd,
   fetchFromGitHub,
-  future,
   ipython,
   lib,
   prompt-toolkit,
@@ -16,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "greatfet";
-  version = "2025.0.0";
+  version = "2026.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greatscottgadgets";
     repo = "greatfet";
     tag = "v${version}";
-    hash = "sha256-tY1ZUtjCeb0+EmmbzKbIcPQrjHc3JzgA/6yDuFwwHu4=";
+    hash = "sha256-qXPNatakMVtvl26FG1bx+ngCeqRpg1So6qFamKK8WWk=";
   };
 
   sourceRoot = "${src.name}/host";
@@ -40,7 +39,6 @@ buildPythonPackage rec {
 
   dependencies = [
     cmsis-svd
-    future
     ipython
     prompt-toolkit
     pyfwup
