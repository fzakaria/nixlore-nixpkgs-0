From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.evolutionhttp: fix dependencies
Date: Tue, 18 Aug 2026 19:12:55 +0000
Message-ID: <554025.patch.b89422aead2b@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/b89422aead2bdb860909053803aa5253d5890d04
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/evolutionhttp/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/evolutionhttp/default.nix b/pkgs/development/python-modules/evolutionhttp/default.nix
index d9b3a2a4a5f7..d6103023cea6 100644
--- a/pkgs/development/python-modules/evolutionhttp/default.nix
+++ b/pkgs/development/python-modules/evolutionhttp/default.nix
@@ -7,8 +7,9 @@
   hatchling,
 
   # dependencies
-  aiofiles,
   aiohttp,
+  pyserial-asyncio-fast,
+  pyserial,
 
   # tests
   mock,
@@ -28,8 +29,9 @@ buildPythonPackage rec {
   build-system = [ hatchling ];
 
   dependencies = [
-    aiofiles
     aiohttp
+    pyserial
+    pyserial-asyncio-fast
   ];
 
   nativeCheckInputs = [
