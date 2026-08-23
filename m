From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.sse-starlette: migrate to finalAttrs
Date: Sun, 23 Aug 2026 23:51:52 +0000
Message-ID: <555900.patch.97597dff0441@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/97597dff04414de4b7e380195069509d0af33446
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sse-starlette/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sse-starlette/default.nix b/pkgs/development/python-modules/sse-starlette/default.nix
index 4491375e6c19..0a5708af8604 100644
--- a/pkgs/development/python-modules/sse-starlette/default.nix
+++ b/pkgs/development/python-modules/sse-starlette/default.nix
@@ -23,7 +23,7 @@
   uvicorn,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sse-starlette";
   version = "3.4.5";
   pyproject = true;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sysid";
     repo = "sse-starlette";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-b0iNu9CN4Tca2hGU0Rpr/v0Q4KWNPQNCp9BY5YnzjzA=";
   };
 
@@ -86,8 +86,8 @@ buildPythonPackage rec {
   meta = {
     description = "Server Sent Events for Starlette and FastAPI";
     homepage = "https://github.com/sysid/sse-starlette";
-    changelog = "https://github.com/sysid/sse-starlette/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/sysid/sse-starlette/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
