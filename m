From: "dylan" <dylan@marimo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marimo: 0.14.16 -> 0.15.2
Date: Sat, 30 Aug 2025 22:59:20 +0000
Message-ID: <438746.patch.d598b3df1376@nixpkgs.nixlore.dev>
In-Reply-To: <438746@nixpkgs.nixlore.dev>
References: <438746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438746/commits/d598b3df1376ef9df3ddc3997100506f44f60dfd
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/marimo/default.nix           | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 267cfc589754..3cf144ae9961 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -5,18 +5,18 @@
   pythonOlder,
 
   # build-system
-  hatchling,
+  uv-build,
 
   # dependencies
   click,
   docutils,
   itsdangerous,
   jedi,
+  loro,
   markdown,
   narwhals,
   packaging,
   psutil,
-  pycrdt,
   pygments,
   pymdown-extensions,
   pyyaml,
@@ -33,32 +33,27 @@
 
 buildPythonPackage rec {
   pname = "marimo";
-  version = "0.14.16";
+  version = "0.15.2";
   pyproject = true;
 
   # The github archive does not include the static assets
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8PKRrH+m+HyAcvQBnG6fY1rX77N+AhTyJUPI3ZgwQtE=";
+    hash = "sha256-cmkz/ZyVYfpz4yOxghsXPF4PhRluwqSXo1CcwvwkXFg=";
   };
 
-  build-system = [ hatchling ];
-
-  pythonRelaxDeps = [
-    "pycrdt"
-    "websockets"
-  ];
+  build-system = [ uv-build ];
 
   dependencies = [
     click
     docutils
     itsdangerous
     jedi
+    loro
     markdown
     narwhals
     packaging
     psutil
-    pycrdt
     pygments
     pymdown-extensions
     pyyaml
