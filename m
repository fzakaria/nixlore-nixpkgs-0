From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.graphql-core: 3.2.13 -> 3.3.2
Date: Mon, 23 Nov 2026 21:37:32 +0000
Message-ID: <592278.patch.ae076365dcb8@nixpkgs.nixlore.dev>
In-Reply-To: <592278@nixpkgs.nixlore.dev>
References: <592278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592278/commits/ae076365dcb8a685bab1981aa18d4555a8d334b0
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/graphql-core/default.nix     | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index 9704e34cdfee..b348cd12ef22 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -2,7 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  uv-build,
+  anyio,
   pytest-describe,
   pytest-asyncio,
   pytestCheckHook,
@@ -10,30 +11,28 @@
 
 buildPythonPackage rec {
   pname = "graphql-core";
-  version = "3.2.13";
+  version = "3.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "graphql-python";
     repo = "graphql-core";
     tag = "v${version}";
-    hash = "sha256-06oxzqUVgmfEQXGmJLgMKw3/gCIMNyyXpwIO4rj7FYc=";
+    hash = "sha256-bn3Am0ulF1zD5dwFkuXBfxSc46CxUBKwTmCEl7SqAuM=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail ', "setuptools>=59,<85"' ""
-
     # avoid big pytest-benchmark dependency
-    substituteInPlace setup.cfg \
-      --replace-fail "addopts = --benchmark-disable" ""
+    substituteInPlace pyproject.toml \
+      --replace-fail "addopts = \"--benchmark-disable\"" ""
   '';
 
   build-system = [
-    poetry-core
+    uv-build
   ];
 
   nativeCheckInputs = [
+    anyio
     pytest-asyncio
     pytest-describe
     pytestCheckHook
