From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.opack2: use finalAttrs
Date: Thu, 19 Nov 2026 06:52:01 +0000
Message-ID: <590252.patch.e90a80278dcc@nixpkgs.nixlore.dev>
In-Reply-To: <590252@nixpkgs.nixlore.dev>
References: <590252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590252/commits/e90a80278dcca033a65550053bea90b170c91cf5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opack2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/opack2/default.nix b/pkgs/development/python-modules/opack2/default.nix
index 6b29da530fd3..5e15042e66fc 100644
--- a/pkgs/development/python-modules/opack2/default.nix
+++ b/pkgs/development/python-modules/opack2/default.nix
@@ -8,7 +8,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "opack2";
   version = "0.2.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "doronz88";
     repo = "opack2";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-JOcfchR3ga2QyvtVEWhfIplP1BwwB0SaFY1qe869wuk=";
   };
 
@@ -34,10 +34,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/doronz88/opack2/releases/tag/${src.tag}";
+    changelog = "https://github.com/doronz88/opack2/releases/tag/${finalAttrs.src.tag}";
     description = "Python library for parsing the opack format";
     homepage = "https://github.com/doronz88/opack2";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
