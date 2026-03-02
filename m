From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.arviz-base: 0.8.2 -> 1.1.0
Date: Mon, 02 Mar 2026 23:47:56 +0000
Message-ID: <496016.patch.44d3834454ae@nixpkgs.nixlore.dev>
In-Reply-To: <496016@nixpkgs.nixlore.dev>
References: <496016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496016/commits/44d3834454ae972cedc614f7641613cf4b9ee048
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz-base/compare/v0.8.2...v1.1.0

Changelog:
https://github.com/arviz-devs/arviz-base/blob/v1.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/arviz-base/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arviz-base/default.nix b/pkgs/development/python-modules/arviz-base/default.nix
index 2b673f93e9cb..32f7a70f191f 100644
--- a/pkgs/development/python-modules/arviz-base/default.nix
+++ b/pkgs/development/python-modules/arviz-base/default.nix
@@ -7,6 +7,7 @@
   flit-core,
 
   # dependencies
+  lazy-loader,
   numpy,
   typing-extensions,
   xarray,
@@ -23,14 +24,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz-base";
-  version = "0.8.2";
+  version = "1.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "arviz-base";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g2DmhYqO9dgvDZwAXXSDFn5wHU0BvxXNgOzk6mmEmsw=";
+    hash = "sha256-/v1LPgM2rDw9Z0en0MYGELGiRlmwQX4ILKsBEqOhhSs=";
   };
 
   build-system = [
@@ -38,6 +40,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    lazy-loader
     numpy
     typing-extensions
     xarray
