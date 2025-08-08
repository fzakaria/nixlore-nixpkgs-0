From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.huum: refactor
Date: Fri, 08 Aug 2025 06:16:52 +0000
Message-ID: <431930.patch.6f9aedc4c5e6@nixpkgs.nixlore.dev>
In-Reply-To: <431930@nixpkgs.nixlore.dev>
References: <431930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431930/commits/6f9aedc4c5e69884842117c3a9731eff73c55003
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huum/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/huum/default.nix b/pkgs/development/python-modules/huum/default.nix
index 2442a8456828..6ca367b693b3 100644
--- a/pkgs/development/python-modules/huum/default.nix
+++ b/pkgs/development/python-modules/huum/default.nix
@@ -7,7 +7,6 @@
   poetry-core,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "0.8.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "frwickst";
     repo = "pyhuum";
@@ -24,12 +21,13 @@ buildPythonPackage rec {
     hash = "sha256-8wldXJAdo1PK4bKX0rKJjNwwTS5FSgr9RcwiyVhESb8=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     mashumaro
-  ];
+  ]
+  ++ aiohttp.optional-dependencies.speedups;
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -41,8 +39,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library for Huum saunas";
     homepage = "https://github.com/frwickst/pyhuum";
-    changelog = "https://github.com/frwickst/pyhuum/releases/tag/${version}";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/frwickst/pyhuum/releases/tag/${src.tag}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
