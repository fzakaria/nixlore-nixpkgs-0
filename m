From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anybadge: 1.16.0 -> 1.18.0
Date: Sat, 14 Nov 2026 10:38:41 +0000
Message-ID: <588062.patch.2e32f76df114@nixpkgs.nixlore.dev>
In-Reply-To: <588062@nixpkgs.nixlore.dev>
References: <588062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588062/commits/2e32f76df114d33a233b87c04d20cf0df5ae4949
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jongracecox/anybadge/compare/refs/tags/v1.16.0...v1.18.0

Changelog: https://github.com/jongracecox/anybadge/releases/tag/v1.18.0
---
 pkgs/development/python-modules/anybadge/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/anybadge/default.nix b/pkgs/development/python-modules/anybadge/default.nix
index 8f71314fd8f7..9ab9b929dfb5 100644
--- a/pkgs/development/python-modules/anybadge/default.nix
+++ b/pkgs/development/python-modules/anybadge/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  setuptools-scm,
   packaging,
   pytestCheckHook,
   requests,
@@ -11,23 +12,19 @@
 
 buildPythonPackage rec {
   pname = "anybadge";
-  version = "1.16.0";
+  version = "1.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jongracecox";
     repo = "anybadge";
     tag = "v${version}";
-    hash = "sha256-9qGmiIGzVdWHMyurMqTqEz+NKYlc/5zt6HPsssCH4Pk=";
+    hash = "sha256-do6W20O0gy421W72/XN2lQ+CTzM+74vq/ImUEMkP7tM=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '=get_version(),' "='$version',"
-  '';
-
   build-system = [
     setuptools
+    setuptools-scm
   ];
 
   dependencies = [
