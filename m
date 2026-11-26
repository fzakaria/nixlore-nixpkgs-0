From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 92/93] python3Packages.graphql-core: 3.2.13 -> 3.3.2
Date: Thu, 26 Nov 2026 10:37:59 +0000
Message-ID: <593545.patch.74734531115d@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/74734531115d2034c40bd684a5c3eeab3fba1136
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/graphql-core/default.nix   | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index 9704e34cdfee..1c2b02b6a9aa 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -2,39 +2,39 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  uv-build,
   poetry-core,
   pytest-describe,
+  anyio,
+  pytest-aio,
+  pytest-timeout,
+  pytest-benchmark,
   pytest-asyncio,
   pytestCheckHook,
 }:
 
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
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail ', "setuptools>=59,<85"' ""
-
-    # avoid big pytest-benchmark dependency
-    substituteInPlace setup.cfg \
-      --replace-fail "addopts = --benchmark-disable" ""
-  '';
-
   build-system = [
-    poetry-core
+    uv-build
   ];
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-timeout
+    pytest-aio
+    anyio
+    pytest-benchmark
     pytest-describe
     pytestCheckHook
   ];
