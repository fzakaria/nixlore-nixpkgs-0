From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.librouteros: 3.4.1 -> 3.4.2
Date: Thu, 12 Feb 2026 07:48:27 +0000
Message-ID: <489702.patch.bf4334efd39e@nixpkgs.nixlore.dev>
In-Reply-To: <489702@nixpkgs.nixlore.dev>
References: <489702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489702/commits/bf4334efd39e2ae1a10c6d03c10a1258e479201d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/luqasz/librouteros/blob/3.4.2/CHANGELOG.rst
---
 .../python-modules/librouteros/default.nix      | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/librouteros/default.nix b/pkgs/development/python-modules/librouteros/default.nix
index 99507057f1f6..ce0fcb0b2914 100644
--- a/pkgs/development/python-modules/librouteros/default.nix
+++ b/pkgs/development/python-modules/librouteros/default.nix
@@ -2,33 +2,42 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hypothesis,
   pytest-asyncio,
   pytest-xdist,
   pytestCheckHook,
-  poetry-core,
+  stamina,
   toml,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "librouteros";
-  version = "3.4.1";
+  version = "3.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "luqasz";
     repo = "librouteros";
     tag = version;
-    hash = "sha256-vN12LYqFOU7flD6bTFtGw5VhPJ238pZ0MStM3ljwDU4=";
+    hash = "sha256-5b/f8B0npEF81nfYGpQ6vT9Px45m0ACQry6CJUXjIiI=";
   };
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.18,<0.9.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
 
   dependencies = [ toml ];
 
   nativeCheckInputs = [
+    hypothesis
     pytest-asyncio
     pytest-xdist
     pytestCheckHook
+    stamina
   ];
 
   disabledTests = [
