From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/91] python3Packages.letpot: 0.6.4 -> 0.7.0
Date: Wed, 03 Jun 2026 02:53:23 +0000
Message-ID: <527384.patch.895525670b27@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384/commits/895525670b272dee5200771facff1bfe710852df
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpelgrom/python-letpot/compare/v0.6.4...v0.7.0

Changelog: https://github.com/jpelgrom/python-letpot/releases/tag/v0.7.0
---
 pkgs/development/python-modules/letpot/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/letpot/default.nix b/pkgs/development/python-modules/letpot/default.nix
index c6264c7e047a..27cc39a877af 100644
--- a/pkgs/development/python-modules/letpot/default.nix
+++ b/pkgs/development/python-modules/letpot/default.nix
@@ -3,22 +3,23 @@
   aiomqtt,
   buildPythonPackage,
   fetchFromGitHub,
+  freezegun,
   lib,
   poetry-core,
   pytest-asyncio,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "letpot";
-  version = "0.6.4";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpelgrom";
     repo = "python-letpot";
-    tag = "v${version}";
-    hash = "sha256-ayNgRJb+/hfxxfLQv+RyKiOaYHK50ZrROeeDAsAGCVE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w4WS0AyNd4dNtA/fBKieDW2YXwBFltRkJvaGemRjsv4=";
   };
 
   build-system = [ poetry-core ];
@@ -31,15 +32,16 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "letpot" ];
 
   nativeCheckInputs = [
+    freezegun
     pytest-asyncio
     pytestCheckHook
   ];
 
   meta = {
-    changelog = "https://github.com/jpelgrom/python-letpot/releases/tag/${src.tag}";
+    changelog = "https://github.com/jpelgrom/python-letpot/releases/tag/${finalAttrs.src.tag}";
     description = "Asynchronous Python client for LetPot hydroponic gardens";
     homepage = "https://github.com/jpelgrom/python-letpot";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
