From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.graphql-core: 3.2.13 -> 3.3.1
Date: Tue, 17 Nov 2026 09:42:42 +0000
Message-ID: <589427.patch.ee661ff21895@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/ee661ff2189584cf30cc679793307378b88f1f3d
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/graphql-python/graphql-core/releases/tag/v3.3.1
---
 .../python-modules/graphql-core/default.nix   | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index 9704e34cdfee..02c85b8a6696 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -2,40 +2,42 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  uv-build,
+  anyio,
   pytest-describe,
   pytest-asyncio,
+  pytest-timeout,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "graphql-core";
-  version = "3.2.13";
+  version = "3.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "graphql-python";
     repo = "graphql-core";
     tag = "v${version}";
-    hash = "sha256-06oxzqUVgmfEQXGmJLgMKw3/gCIMNyyXpwIO4rj7FYc=";
+    hash = "sha256-oQwWSLt2KqFSYzsBNdavo51XBuYhXh3R4VrS7EO8gUU=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail ', "setuptools>=59,<85"' ""
-
     # avoid big pytest-benchmark dependency
-    substituteInPlace setup.cfg \
-      --replace-fail "addopts = --benchmark-disable" ""
+    substituteInPlace pyproject.toml \
+      --replace-fail "addopts = \"--benchmark-disable\"" "" \
+      --replace-fail "uv_build>=0.12,<0.13" "uv_build"
   '';
 
   build-system = [
-    poetry-core
+    uv-build
   ];
 
   nativeCheckInputs = [
+    anyio
     pytest-asyncio
     pytest-describe
+    pytest-timeout
     pytestCheckHook
   ];
 
