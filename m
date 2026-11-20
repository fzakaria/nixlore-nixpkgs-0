From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] reuse: follow the upstream move to Codeberg
Date: Fri, 20 Nov 2026 15:52:49 +0000
Message-ID: <590894.patch.781d34220886@nixpkgs.nixlore.dev>
In-Reply-To: <590894@nixpkgs.nixlore.dev>
References: <590894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590894/commits/781d342208864c57060b5396b6a675506628f8c8
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reuse/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
index 422fc09b9ec6..4216fa0db4da 100644
--- a/pkgs/development/python-modules/reuse/default.nix
+++ b/pkgs/development/python-modules/reuse/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   poetry-core,
   sphinxHook,
   furo,
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
   version = "6.2.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "fsfe";
     repo = "reuse-tool";
     tag = "v${finalAttrs.version}";
@@ -88,8 +88,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Tool for compliance with the REUSE Initiative recommendations";
-    homepage = "https://github.com/fsfe/reuse-tool";
-    changelog = "https://github.com/fsfe/reuse-tool/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://codeberg.org/fsfe/reuse-tool";
+    changelog = "https://codeberg.org/fsfe/reuse-tool/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
     license = with lib.licenses; [
       asl20
       cc-by-sa-40
