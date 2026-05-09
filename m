From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiosonic: migrate to finalAttrs
Date: Sat, 09 May 2026 13:48:56 +0000
Message-ID: <518399.patch.e9b39bebbd02@nixpkgs.nixlore.dev>
In-Reply-To: <518399@nixpkgs.nixlore.dev>
References: <518399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518399/commits/e9b39bebbd02fdb6e1c22f68f84f8045fdb8454f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosonic/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiosonic/default.nix b/pkgs/development/python-modules/aiosonic/default.nix
index bb903ec294b5..8a558ee1fac2 100644
--- a/pkgs/development/python-modules/aiosonic/default.nix
+++ b/pkgs/development/python-modules/aiosonic/default.nix
@@ -18,7 +18,7 @@
   uvicorn,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiosonic";
   version = "0.31.1";
   pyproject = true;
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sonic182";
     repo = "aiosonic";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-f0MSUGdwq0If4LrZmMqYmdyycfTKroCfkkkX/l0v8QM=";
   };
 
@@ -124,8 +124,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python asyncio http client";
     homepage = "https://github.com/sonic182/aiosonic";
-    changelog = "https://github.com/sonic182/aiosonic/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/sonic182/aiosonic/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ geraldog ];
   };
-}
+})
