From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.qtile-bonsai: 0.5.0 -> 0.6.0
Date: Thu, 04 Sep 2025 11:19:22 +0000
Message-ID: <440121.patch.0a1b8b83172e@nixpkgs.nixlore.dev>
In-Reply-To: <440121@nixpkgs.nixlore.dev>
References: <440121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440121/commits/0a1b8b83172e29aaeea1791fe84215de74b105d1
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtile-bonsai/default.nix      | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/qtile-bonsai/default.nix b/pkgs/development/python-modules/qtile-bonsai/default.nix
index 38f10c885182..f632fcceaae3 100644
--- a/pkgs/development/python-modules/qtile-bonsai/default.nix
+++ b/pkgs/development/python-modules/qtile-bonsai/default.nix
@@ -4,34 +4,31 @@
   fetchFromGitHub,
   cairocffi,
   cffi,
-  strenum,
   psutil,
   xcffib,
-  pdm-backend,
+  uv-build,
   pyside6,
   pyvirtualdisplay,
   pytestCheckHook,
   qtile,
 }:
-
 buildPythonPackage rec {
   pname = "qtile-bonsai";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aravinda0";
     repo = "qtile-bonsai";
     tag = "v${version}";
-    hash = "sha256-1wiBrLQDdQGsoZAT5XUzmuloVo90y+GZu1bqPrbQl48=";
+    hash = "sha256-JCElI4Ymr99p9dj++N9lyTFNmikntBwwImYREXFsUo0=";
   };
 
   build-system = [
-    pdm-backend
+    uv-build
   ];
 
   dependencies = [
-    strenum
     psutil
   ];
 
@@ -45,6 +42,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'uv_build>=0.8.13,<0.9.0' 'uv_build'
+  '';
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
