From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mat2: use finalAttrs
Date: Wed, 05 Aug 2026 00:23:52 +0000
Message-ID: <549347.patch.b58d878917ea@nixpkgs.nixlore.dev>
In-Reply-To: <549347@nixpkgs.nixlore.dev>
References: <549347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549347/commits/b58d878917ea09850fb54cf8380eee1be57fa7fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mat2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index aad433edbb19..7ec07a3defbd 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -23,7 +23,7 @@
   versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mat2";
   version = "0.15.0";
   pyproject = true;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jvoisin";
     repo = "mat2";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-8i0ZGIy1yFPXk3WX5li4m9wZvSB6V4hX+D3rMGL4WLQ=";
   };
 
@@ -99,9 +99,9 @@ buildPythonPackage rec {
   meta = {
     description = "Handy tool to trash your metadata";
     homepage = "https://github.com/jvoisin/mat2";
-    changelog = "https://github.com/jvoisin/mat2/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/jvoisin/mat2/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.lgpl3Plus;
     mainProgram = "mat2";
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
