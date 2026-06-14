From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.asyncpraw: 7.8.1-unstable-2025-10-08 -> 8.0.1 https://github.com/praw-dev/asyncpraw/releases/tag/v8.0.0 https://github.com/praw-dev/asyncpraw/releases/tag/v8.0.1
Date: Sun, 14 Jun 2026 11:01:00 +0000
Message-ID: <531613.patch.5ad07b37b891@nixpkgs.nixlore.dev>
In-Reply-To: <531613@nixpkgs.nixlore.dev>
References: <531613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531613/commits/5ad07b37b891b55a4b8cc1569f0ab6a067a98fd8
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncpraw/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/asyncpraw/default.nix b/pkgs/development/python-modules/asyncpraw/default.nix
index c707deb59829..8d7910730f9f 100644
--- a/pkgs/development/python-modules/asyncpraw/default.nix
+++ b/pkgs/development/python-modules/asyncpraw/default.nix
@@ -17,19 +17,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncpraw";
-  version = "7.8.1-unstable-2025-10-08";
+  version = "8.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "praw-dev";
     repo = "asyncpraw";
-    rev = "9221cbef5d94fce9ecc92376cbab084f0082502d";
-    hash = "sha256-/7x7XYw1JDVaoc2+wKWW3iUkyfI6MVtBNP9G1AEUp4Y=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lVRIZP9XsUEM1Czl4YC10EdSC8RmO5ugPgo3THyqi9A=";
   };
 
   pythonRelaxDeps = [
-    "coverage"
     "defusedxml"
+    "update-checker"
   ];
 
   build-system = [ hatchling ];
@@ -38,12 +38,12 @@ buildPythonPackage (finalAttrs: {
     aiofiles
     aiohttp
     asyncprawcore
-    coverage
     defusedxml
     update-checker
   ];
 
   nativeCheckInputs = [
+    coverage
     pytestCheckHook
     pytest-asyncio
     pytest-vcr
