From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aioptdevices: migrate to pyprojectVersionPatchHook
Date: Wed, 18 Nov 2026 06:26:07 +0000
Message-ID: <589771.patch.f4e702f5fcf9@nixpkgs.nixlore.dev>
In-Reply-To: <589771@nixpkgs.nixlore.dev>
References: <589771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589771/commits/f4e702f5fcf929053c4197ae2cd91c3ac740827d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioptdevices/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
index 3352260fe327..7e0a5dcb46b8 100644
--- a/pkgs/development/python-modules/aioptdevices/default.nix
+++ b/pkgs/development/python-modules/aioptdevices/default.nix
@@ -9,6 +9,7 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
+  pyprojectVersionPatchHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -25,8 +26,7 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail ", 'versioningit'" "" \
-      --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'
+      --replace-fail ", 'versioningit'" ""
 
     # test_connection.py imports secret.py at module level. It holds live API
     # credentials and is gitignored upstream, so create a stub to allow collection
@@ -36,6 +36,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     orjson
