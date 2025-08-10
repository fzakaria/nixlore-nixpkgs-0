From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.httpx-sse: 0.4.0 -> 0.4.1
Date: Sun, 10 Aug 2025 19:09:07 +0000
Message-ID: <432596.patch.b168739e29e5@nixpkgs.nixlore.dev>
In-Reply-To: <432596@nixpkgs.nixlore.dev>
References: <432596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432596/commits/b168739e29e5dfd078b9ba318d33c39aba68ad07
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/florimondmanca/httpx-sse/blob/refs/tags/0.4.1/CHANGELOG.md
---
 .../python-modules/httpx-sse/default.nix      | 25 +++++--------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/httpx-sse/default.nix b/pkgs/development/python-modules/httpx-sse/default.nix
index 622e8ae033d4..af17e3a88124 100644
--- a/pkgs/development/python-modules/httpx-sse/default.nix
+++ b/pkgs/development/python-modules/httpx-sse/default.nix
@@ -2,44 +2,30 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
-  setuptools,
-  setuptools-scm,
-  wheel,
   httpx,
   pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
+  setuptools-scm,
+  setuptools,
   sse-starlette,
 }:
 
 buildPythonPackage rec {
   pname = "httpx-sse";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "florimondmanca";
     repo = "httpx-sse";
     tag = version;
-    hash = "sha256-nU8vkmV/WynzQrSrq9+FQXtfAJPVLpMsRSuntU0HWrE=";
+    hash = "sha256-bSozSZmbRU5sc3jvVUOAXQWVBA8GhzM2R26uPdabS+w=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/florimondmanca/httpx-sse/commit/643938c805e671fa20adcf314b447f862b77bcda.patch?full_index=1";
-      hash = "sha256-V2PyTlleyoLa0DuvdlU8zGNsI9C8bTjMUcLjx81/e5k=";
-    })
-  ];
-
-  # pytest-cov configuration is not necessary for packaging
-  postPatch = ''
-    rm setup.cfg
-  '';
-
   build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
   dependencies = [ httpx ];
@@ -48,6 +34,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
     sse-starlette
   ];
