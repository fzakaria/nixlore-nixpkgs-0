From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-jsonrpc-server: drop
Date: Tue, 11 Nov 2025 17:04:44 +0000
Message-ID: <460711.patch.442dce9b02ad@nixpkgs.nixlore.dev>
In-Reply-To: <460711@nixpkgs.nixlore.dev>
References: <460711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460711/commits/442dce9b02ad93a8fbecdedc8b12810a92176a5d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems no longer needed.
Co-authored-by: Jörg Thalheim <joerg@thalheim.io>
---
 .../python-jsonrpc-server/default.nix         | 55 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-jsonrpc-server/default.nix

diff --git a/pkgs/development/python-modules/python-jsonrpc-server/default.nix b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
deleted file mode 100644
index 5e28423202c1..000000000000
--- a/pkgs/development/python-modules/python-jsonrpc-server/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  mock,
-  pytest-cov-stub,
-  pytestCheckHook,
-  pythonOlder,
-  setuptools,
-  ujson,
-  versioneer,
-}:
-
-buildPythonPackage rec {
-  pname = "python-jsonrpc-server";
-  version = "0.4.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.11";
-
-  src = fetchFromGitHub {
-    owner = "palantir";
-    repo = "python-jsonrpc-server";
-    tag = version;
-    hash = "sha256-hlMw+eL1g+oe5EG7mwK8jSX0UcOQo7La+BZ3tjEojl0=";
-  };
-
-  postPatch = ''
-    # Remove vendorized versioneer.py
-    rm versioneer.py
-  '';
-
-  build-system = [
-    setuptools
-    versioneer
-  ];
-
-  dependencies = [ ujson ];
-
-  nativeCheckInputs = [
-    mock
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "pyls_jsonrpc" ];
-
-  meta = with lib; {
-    description = "Module for erver implementation of the JSON RPC 2.0 protocol";
-    homepage = "https://github.com/palantir/python-jsonrpc-server";
-    changelog = "https://github.com/palantir/python-jsonrpc-server/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mic92 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e230db59992e..fdba1a1207f7 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -365,6 +365,7 @@ mapAliases {
   python-bring-api = throw "python-bring-api was removed because Home Assistant switched to bring-api"; # added 2025-10-03
   python-ethtool = throw "'python-ethtool' has been renamed to/replaced by 'ethtool'"; # Converted to throw 2025-10-29
   python-igraph = throw "'python-igraph' has been renamed to/replaced by 'igraph'"; # Converted to throw 2025-10-29
+  python-jsonrpc-server = throw "python-jsonrpc-server has been removed because it was no longer used by anything"; # added 2025-11-11
   python-Levenshtein = throw "'python-Levenshtein' has been renamed to/replaced by 'levenshtein'"; # Converted to throw 2025-10-29
   python-lz4 = throw "'python-lz4' has been renamed to/replaced by 'lz4'"; # Converted to throw 2025-10-29
   python-simple-hipchat = throw "'python-simple-hipchat' has been removed because it was broken and unmaintained"; # added 2025-08-26
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd4f5b271953..efea5e74069f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15048,8 +15048,6 @@ self: super: with self; {
 
   python-jsonpath = callPackage ../development/python-modules/python-jsonpath { };
 
-  python-jsonrpc-server = callPackage ../development/python-modules/python-jsonrpc-server { };
-
   python-juicenet = callPackage ../development/python-modules/python-juicenet { };
 
   python-kadmin-rs = callPackage ../development/python-modules/python-kadmin-rs { };
