From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] python3Packages.dingz: modernize
Date: Tue, 18 Aug 2026 15:18:09 +0000
Message-ID: <553966.patch.40d4b2376878@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/40d4b237687830206d1cd7715d5e2728dcd8921b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dingz/default.nix          | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dingz/default.nix b/pkgs/development/python-modules/dingz/default.nix
index e7ca037c11b0..8af37d21e9da 100644
--- a/pkgs/development/python-modules/dingz/default.nix
+++ b/pkgs/development/python-modules/dingz/default.nix
@@ -5,24 +5,31 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
+  pkg-resources-backport,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dingz";
   version = "0.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-dingz";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-bCytQwLWw8D1UkKb/3LQ301eDCkVR4alD6NHjTs6I+4=";
   };
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [ "async_timeout" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     async-timeout
     click
+    pkg-resources-backport
   ];
 
   # Project has no tests
@@ -32,9 +39,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python API for interacting with Dingz devices";
-    mainProgram = "dingz";
     homepage = "https://github.com/home-assistant-ecosystem/python-dingz";
+    changelog = "https://github.com/home-assistant-ecosystem/python-dingz/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "dingz";
   };
-}
+})
