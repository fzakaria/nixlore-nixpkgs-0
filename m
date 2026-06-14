From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.asyncprawcore: 3.0.2 -> 4.0.0
Date: Sun, 14 Jun 2026 11:00:59 +0000
Message-ID: <531613.patch.79c40ccc5906@nixpkgs.nixlore.dev>
In-Reply-To: <531613@nixpkgs.nixlore.dev>
References: <531613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531613/commits/79c40ccc5906e9e43323999436ac55095958a00c
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncprawcore/default.nix     | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/asyncprawcore/default.nix b/pkgs/development/python-modules/asyncprawcore/default.nix
index b6a34a6a2b9a..3e172364d65b 100644
--- a/pkgs/development/python-modules/asyncprawcore/default.nix
+++ b/pkgs/development/python-modules/asyncprawcore/default.nix
@@ -3,7 +3,7 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  hatchling,
   pytestCheckHook,
   pytest-asyncio,
   pytest-vcr,
@@ -11,19 +11,19 @@
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "asyncprawcore";
-  version = "3.0.2";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "praw-dev";
     repo = "asyncprawcore";
-    tag = "v${version}";
-    hash = "sha256-0FOMY/0LXGcHwDe4t+NMAovMhX83/mMv8sWvIf5gxok=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kpqd6H8uiqp4rM+8B+qJxfslrY5uvRTEARwh/0runIg=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
@@ -53,8 +53,8 @@ buildPythonPackage rec {
   meta = {
     description = "Low-level asynchronous communication layer for Async PRAW";
     homepage = "https://asyncpraw.readthedocs.io/";
-    changelog = "https://github.com/praw-dev/asyncprawcore/blob/v${version}/CHANGES.rst";
+    changelog = "https://github.com/praw-dev/asyncprawcore/blob/v${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.amadejkastelic ];
   };
-}
+})
