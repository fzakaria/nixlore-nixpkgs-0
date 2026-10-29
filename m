From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pykdebugparser: use finalAttrs
Date: Thu, 29 Oct 2026 04:18:54 +0000
Message-ID: <580378.patch.a88a1ed95b8a@nixpkgs.nixlore.dev>
In-Reply-To: <580378@nixpkgs.nixlore.dev>
References: <580378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580378/commits/a88a1ed95b8a9491b16c1cf4d8e75bf2d93589b7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pykdebugparser/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pykdebugparser/default.nix b/pkgs/development/python-modules/pykdebugparser/default.nix
index d35774093871..3203936ec1e0 100644
--- a/pkgs/development/python-modules/pykdebugparser/default.nix
+++ b/pkgs/development/python-modules/pykdebugparser/default.nix
@@ -10,7 +10,7 @@
   termcolor,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pykdebugparser";
   version = "1.10.0";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "matan1008";
     repo = "pykdebugparser";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-yu0QOZVwRnY/aA4Q6eWqgr1y3QuIRuUEfjXLC7jIKPk=";
   };
 
@@ -40,11 +40,11 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/matan1008/pykdebugparser/releases/tag/${src.tag}";
+    changelog = "https://github.com/matan1008/pykdebugparser/releases/tag/${finalAttrs.src.tag}";
     description = "Kdebug events and ktraces parser";
     homepage = "https://github.com/matan1008/pykdebugparser";
     license = lib.licenses.mit;
     mainProgram = "pykdebugparser";
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
