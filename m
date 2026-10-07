From: "Jon Bergerandi" <jonbergerandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vdirsyncer: 0.20.0 -> 0.21.0
Date: Wed, 07 Oct 2026 09:48:16 +0000
Message-ID: <571238.patch.224377c37429@nixpkgs.nixlore.dev>
In-Reply-To: <571238@nixpkgs.nixlore.dev>
References: <571238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571238/commits/224377c37429a39f7b4d801939843a650b7a7224
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pimutils/vdirsyncer/blob/v0.21.0/CHANGELOG.rst

tenacity is a new required dependency.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/vdirsyncer/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 92a51a2f0678..5615c50bf653 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -14,6 +14,7 @@
   aiostream,
   aiohttp-oauthlib,
   aiohttp,
+  tenacity,
   pytest-asyncio,
   trustme,
   aioresponses,
@@ -23,12 +24,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vdirsyncer";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-/rGlM1AKlcFP0VVzOhBW/jWRklU9gsB8a6BPy/xAsS0=";
+    hash = "sha256-tqwEC4gNpnWPZcF6NpVy9i5zI76NIc0zDCb6E00bE3M=";
   };
 
   build-system = [
@@ -42,6 +43,7 @@ buildPythonPackage (finalAttrs: {
     requests
     aiostream
     aiohttp
+    tenacity
   ];
 
   optional-dependencies = {
