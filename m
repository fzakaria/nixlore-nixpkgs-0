From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiosonos: migrate to pyprojectVersionPatchHook
Date: Tue, 17 Nov 2026 21:01:19 +0000
Message-ID: <589635.patch.e8ad8e8cc643@nixpkgs.nixlore.dev>
In-Reply-To: <589635@nixpkgs.nixlore.dev>
References: <589635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589635/commits/e8ad8e8cc643255a2bc8b2cc3fd4858e90255624
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiosonos/default.nix            | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
index efd591cbb5af..8fc47baf7790 100644
--- a/pkgs/development/python-modules/aiosonos/default.nix
+++ b/pkgs/development/python-modules/aiosonos/default.nix
@@ -1,12 +1,13 @@
 {
   lib,
-  aiohttp,
-  orjson,
-  faust-cchardet,
   aiodns,
+  aiohttp,
   brotli,
   buildPythonPackage,
+  faust-cchardet,
   fetchFromGitHub,
+  orjson,
+  pyprojectVersionPatchHook,
   setuptools,
 }:
 
@@ -22,13 +23,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-J2ebWBAEW/kzSdUv5Nl3TOdNNS9nOiW1hOLaEZrjqxA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
-  '';
-
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     orjson
