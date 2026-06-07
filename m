From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.streamlit: 1.55.0 -> 1.58.0
Date: Sun, 07 Jun 2026 09:26:32 +0000
Message-ID: <529081.patch.880e95f7aa91@nixpkgs.nixlore.dev>
In-Reply-To: <529081@nixpkgs.nixlore.dev>
References: <529081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529081/commits/880e95f7aa914573f23ad3deb2d7347a629e2533
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/streamlit/streamlit/releases/tag/1.58.0
---
 .../python-modules/streamlit/default.nix      | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/streamlit/default.nix b/pkgs/development/python-modules/streamlit/default.nix
index 19f9a8376396..7de0016c5fa1 100644
--- a/pkgs/development/python-modules/streamlit/default.nix
+++ b/pkgs/development/python-modules/streamlit/default.nix
@@ -2,12 +2,15 @@
   lib,
   stdenv,
   altair,
+  anyio,
   blinker,
   buildPythonPackage,
   cachetools,
   click,
   fetchPypi,
   gitpython,
+  httptools,
+  itsdangerous,
   numpy,
   packaging,
   pandas,
@@ -15,24 +18,28 @@
   protobuf,
   pyarrow,
   pydeck,
-  setuptools,
+  python-multipart,
   requests,
   rich,
+  setuptools,
+  starlette,
   tenacity,
   toml,
   tornado,
   typing-extensions,
+  uvicorn,
   watchdog,
+  websockets,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "streamlit";
-  version = "1.55.0";
+  version = "1.58.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-AV5RK70C0AD0BH5REY3AhrcOfZxGtKEaM8JQlzE3liY=";
+    hash = "sha256-eKIucIWwU6985UREK/S2cHceaMUJuhvaoFa6Bwj0nD0=";
   };
 
   build-system = [ setuptools ];
@@ -44,23 +51,30 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     altair
+    anyio
     blinker
     cachetools
     click
+    gitpython
+    httptools
+    itsdangerous
     numpy
     packaging
     pandas
     pillow
     protobuf
     pyarrow
+    pydeck
+    python-multipart
     requests
     rich
+    starlette
     tenacity
     toml
-    typing-extensions
-    gitpython
-    pydeck
     tornado
+    typing-extensions
+    uvicorn
+    websockets
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ watchdog ];
 
