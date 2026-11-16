From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohttp-asgi-connector: 1.1.2 -> 1.2.0
Date: Mon, 16 Nov 2026 10:05:46 +0000
Message-ID: <588951.patch.d72054919b2e@nixpkgs.nixlore.dev>
In-Reply-To: <588951@nixpkgs.nixlore.dev>
References: <588951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588951/commits/d72054919b2e1b4e531d345303693a86610289f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thearchitector/aiohttp-asgi-connector/compare/v1.1.2...v1.2.0

Changelog: https://github.com/thearchitector/aiohttp-asgi-connector/releases/tag/v1.2.0
---
 .../aiohttp-asgi-connector/default.nix          | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix b/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix
index e6ebf80bfbe5..0646e653965b 100644
--- a/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix
+++ b/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix
@@ -4,31 +4,38 @@
   buildPythonPackage,
   fastapi,
   fetchFromGitHub,
-  pdm-backend,
   pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
   python-multipart,
+  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohttp-asgi-connector";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thearchitector";
     repo = "aiohttp-asgi-connector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kvHsn8avq0Fi4ceg3ispFoQp0HJKzBv4tgley7XWMrY=";
+    hash = "sha256-tL17gBNYHnHKvG0nK4XmxBM9EjrmfpaNSkdZkLzjrCg=";
   };
 
-  build-system = [ pdm-backend ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.12.18,<0.13.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
 
   dependencies = [ aiohttp ];
 
   nativeCheckInputs = [
     fastapi
     pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
     python-multipart
   ];
@@ -36,7 +43,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "aiohttp_asgi_connector" ];
 
   meta = {
-    description = "An AIOHTTP ClientSession connector for directly interacting with ASGI applications";
+    description = "AIOHTTP ClientSession connector for directly interacting with ASGI applications";
     homepage = "https://github.com/thearchitector/aiohttp-asgi-connector";
     changelog = "https://github.com/thearchitector/aiohttp-asgi-connector/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
