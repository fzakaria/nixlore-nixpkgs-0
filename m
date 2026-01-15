From: "puzzlewolf" <nixos@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.readthedocs-sphinx-ext: remove
Date: Thu, 15 Jan 2026 13:34:22 +0000
Message-ID: <480374.patch.8c34ae4b5735@nixpkgs.nixlore.dev>
In-Reply-To: <480374@nixpkgs.nixlore.dev>
References: <480374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480374/commits/8c34ae4b573533695882afd915a72e3811db7dd5
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../readthedocs-sphinx-ext/default.nix        | 37 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/readthedocs-sphinx-ext/default.nix

diff --git a/pkgs/development/python-modules/readthedocs-sphinx-ext/default.nix b/pkgs/development/python-modules/readthedocs-sphinx-ext/default.nix
deleted file mode 100644
index c373c4b69d8f..000000000000
--- a/pkgs/development/python-modules/readthedocs-sphinx-ext/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  requests,
-  pytestCheckHook,
-  mock,
-  sphinx,
-}:
-
-buildPythonPackage rec {
-  pname = "readthedocs-sphinx-ext";
-  version = "2.2.5";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-7l/VuZ258MGAsjlsvOUoqjZnGVG5UmuwJy2/zlUXvSc=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ requests ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    mock
-    sphinx
-  ];
-
-  meta = {
-    description = "Sphinx extension for Read the Docs overrides";
-    homepage = "https://github.com/rtfd/readthedocs-sphinx-ext";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85382c4d8fad..09e2d80e5eac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16236,8 +16236,6 @@ self: super: with self; {
 
   readme-renderer = callPackage ../development/python-modules/readme-renderer { };
 
-  readthedocs-sphinx-ext = callPackage ../development/python-modules/readthedocs-sphinx-ext { };
-
   realtime = callPackage ../development/python-modules/realtime { };
 
   rebulk = callPackage ../development/python-modules/rebulk { };
