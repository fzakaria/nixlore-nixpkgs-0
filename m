From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reuse: use finalAttrs
Date: Mon, 28 Sep 2026 14:09:19 +0000
Message-ID: <567889.patch.b3d908c1ec81@nixpkgs.nixlore.dev>
In-Reply-To: <567889@nixpkgs.nixlore.dev>
References: <567889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567889/commits/b3d908c1ec81b272c4a7136f2748419b2a4d7733
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reuse/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
index fc6867ac8cdb..2a726d609c72 100644
--- a/pkgs/development/python-modules/reuse/default.nix
+++ b/pkgs/development/python-modules/reuse/default.nix
@@ -25,7 +25,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "reuse";
   version = "6.2.0";
   pyproject = true;
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "fsfe";
     repo = "reuse-tool";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-J49RIt7MxnsMJqJAaGvYgUzXMHAT9/frMmrkhWXe5tQ=";
   };
 
@@ -85,7 +85,7 @@ buildPythonPackage rec {
   meta = {
     description = "Tool for compliance with the REUSE Initiative recommendations";
     homepage = "https://github.com/fsfe/reuse-tool";
-    changelog = "https://github.com/fsfe/reuse-tool/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/fsfe/reuse-tool/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = with lib.licenses; [
       asl20
       cc-by-sa-40
@@ -98,4 +98,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "reuse";
   };
-}
+})
