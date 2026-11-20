From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] reuse: 6.2.0 -> 6.3.0
Date: Fri, 20 Nov 2026 15:52:50 +0000
Message-ID: <590894.patch.50acbb9fddc0@nixpkgs.nixlore.dev>
In-Reply-To: <590894@nixpkgs.nixlore.dev>
References: <590894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590894/commits/50acbb9fddc019d5a39fb0c07a05d10ed57cae3d
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://codeberg.org/fsfe/reuse-tool/releases/tag/v6.3.0
Diff: https://codeberg.org/fsfe/reuse-tool/compare/v6.2.0...v6.3.0
---
 pkgs/development/python-modules/reuse/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
index 4216fa0db4da..4a542fb578b6 100644
--- a/pkgs/development/python-modules/reuse/default.nix
+++ b/pkgs/development/python-modules/reuse/default.nix
@@ -23,20 +23,21 @@
   # test dependencies
   freezegun,
   pytestCheckHook,
+  pytest-lazy-fixtures,
 
   nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "reuse";
-  version = "6.2.0";
+  version = "6.3.0";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "fsfe";
     repo = "reuse-tool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J49RIt7MxnsMJqJAaGvYgUzXMHAT9/frMmrkhWXe5tQ=";
+    hash = "sha256-VxWPEKIJzLhW9l4sP9yl2+sg5kA/p7mlFXkloV1S/hM=";
   };
 
   outputs = [
@@ -69,6 +70,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     freezegun
+    pytest-lazy-fixtures
   ];
 
   disabledTestPaths = [
