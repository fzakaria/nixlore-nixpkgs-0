From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aioesphomeapi: 46.23.0 -> 46.27.0
Date: Wed, 04 Nov 2026 22:36:01 +0000
Message-ID: <583353.patch.26a10b9fe3d9@nixpkgs.nixlore.dev>
In-Reply-To: <583353@nixpkgs.nixlore.dev>
References: <583353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583353/commits/26a10b9fe3d93f3248c6bffc4ed9d0500c90b950
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/aioesphomeapi/compare/v46.23.0...v46.27.0

Changelog: https://github.com/esphome/aioesphomeapi/releases/tag/v46.27.0
---
 .../development/python-modules/aioesphomeapi/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index 96c354a6c63d..e13968cf9360 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -29,16 +29,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioesphomeapi";
-  version = "46.23.0"; # must track the major version that home-assistant pins
+  version = "46.27.0"; # must track the major version that home-assistant pins
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "aioesphomeapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7n6K+MY0s2oOvnbUXrZA/PCamfpel1jYZr4RXzH+Y6s=";
+    hash = "sha256-IRV6yZqP56+3JiY84BQHFsuyj+gOO9gCOvj63uzo+IE=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'setuptools>=84.2.0' setuptools
+  '';
+
   build-system = [
     setuptools
     cython
