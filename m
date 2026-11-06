From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] Revert "python3Packages.evolutionhttp: fix dependencies"
Date: Fri, 06 Nov 2026 01:25:05 +0000
Message-ID: <583840.patch.69b03974294b@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/69b03974294b0e545914bedba40a06677ea573e0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b89422aead2bdb860909053803aa5253d5890d04.
---
 pkgs/development/python-modules/evolutionhttp/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/evolutionhttp/default.nix b/pkgs/development/python-modules/evolutionhttp/default.nix
index d6103023cea6..d9b3a2a4a5f7 100644
--- a/pkgs/development/python-modules/evolutionhttp/default.nix
+++ b/pkgs/development/python-modules/evolutionhttp/default.nix
@@ -7,9 +7,8 @@
   hatchling,
 
   # dependencies
+  aiofiles,
   aiohttp,
-  pyserial-asyncio-fast,
-  pyserial,
 
   # tests
   mock,
@@ -29,9 +28,8 @@ buildPythonPackage rec {
   build-system = [ hatchling ];
 
   dependencies = [
+    aiofiles
     aiohttp
-    pyserial
-    pyserial-asyncio-fast
   ];
 
   nativeCheckInputs = [
