From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/73] python3Packages.python-roborock: 5.0.0 -> 5.5.1
Date: Wed, 06 May 2026 16:42:16 +0000
Message-ID: <517365.patch.ad61540b76ef@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/ad61540b76ef30efa65ea829347c2b6ebd764ec4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-roborock/python-roborock/compare/v5.0.0...v5.5.1

Changelog: https://github.com/Python-roborock/python-roborock/blob/v5.5.1/CHANGELOG.md
---
 .../python-modules/python-roborock/default.nix        | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index 4f7c10581c2f..8e4d835f553e 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -11,6 +11,7 @@
   freezegun,
   hatchling,
   paho-mqtt,
+  protobuf,
   pycryptodome,
   pycryptodomex,
   pyrate-limiter,
@@ -23,17 +24,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-roborock";
-  version = "5.0.0";
+  version = "5.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-roborock";
     repo = "python-roborock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lzr+OBbOjsLpkUsFYNJ37teegWjicUAoW9Jvw3hOvGE=";
+    hash = "sha256-2ShXt2mtMhMugzqOHhY1GT7cQ0K78k/4/bPmmP/uheI=";
   };
 
-  pythonRelaxDeps = [ "pycryptodome" ];
+  pythonRelaxDeps = [
+    "protobuf"
+    "pycryptodome"
+  ];
 
   build-system = [ hatchling ];
 
@@ -43,6 +47,7 @@ buildPythonPackage (finalAttrs: {
     click
     construct
     paho-mqtt
+    protobuf
     pycryptodome
     pyrate-limiter
     vacuum-map-parser-roborock
