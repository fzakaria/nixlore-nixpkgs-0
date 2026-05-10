From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.letpot: 0.6.4 -> 0.7.0
Date: Sun, 10 May 2026 21:28:20 +0000
Message-ID: <518857.patch.e67dfe2f9a71@nixpkgs.nixlore.dev>
In-Reply-To: <518857@nixpkgs.nixlore.dev>
References: <518857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518857/commits/e67dfe2f9a7195518f9af5aa6567d0f5d83ec951
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpelgrom/python-letpot/compare/v0.6.4...v0.7.0

Changelog: https://github.com/jpelgrom/python-letpot/releases/tag/v0.7.0
---
 pkgs/development/python-modules/letpot/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/letpot/default.nix b/pkgs/development/python-modules/letpot/default.nix
index c6264c7e047a..1c387e36810d 100644
--- a/pkgs/development/python-modules/letpot/default.nix
+++ b/pkgs/development/python-modules/letpot/default.nix
@@ -3,6 +3,7 @@
   aiomqtt,
   buildPythonPackage,
   fetchFromGitHub,
+  freezegun,
   lib,
   poetry-core,
   pytest-asyncio,
@@ -11,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "letpot";
-  version = "0.6.4";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpelgrom";
     repo = "python-letpot";
     tag = "v${version}";
-    hash = "sha256-ayNgRJb+/hfxxfLQv+RyKiOaYHK50ZrROeeDAsAGCVE=";
+    hash = "sha256-w4WS0AyNd4dNtA/fBKieDW2YXwBFltRkJvaGemRjsv4=";
   };
 
   build-system = [ poetry-core ];
@@ -31,6 +32,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "letpot" ];
 
   nativeCheckInputs = [
+    freezegun
     pytest-asyncio
     pytestCheckHook
   ];
