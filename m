From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.alive-progress: 3.1.5 -> 3.3.0
Date: Mon, 22 Dec 2025 21:13:56 +0000
Message-ID: <473415.patch.fb9b77ca61e5@nixpkgs.nixlore.dev>
In-Reply-To: <473415@nixpkgs.nixlore.dev>
References: <473415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473415/commits/fb9b77ca61e5dfffeb62403a01784fd9c25700e1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rsalmei/alive-progress/compare/v3.1.5...v3.3.0

Changelog: https://github.com/rsalmei/alive-progress/blob/v3.3.0/CHANGELOG.md
---
 .../python-modules/alive-progress/default.nix      | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/alive-progress/default.nix b/pkgs/development/python-modules/alive-progress/default.nix
index 4455ad39e5f5..5138b45ac842 100644
--- a/pkgs/development/python-modules/alive-progress/default.nix
+++ b/pkgs/development/python-modules/alive-progress/default.nix
@@ -12,14 +12,19 @@
 
 buildPythonPackage rec {
   pname = "alive-progress";
-  version = "3.1.5";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rsalmei";
     repo = "alive-progress";
     tag = "v${version}";
-    hash = "sha256-yJhl0QrMHET9ISDc/D5AEQ7dTJkmcV2SWqy/xmG18uY=";
+    hash = "sha256-2ymLdmaV7mO6tp5bjmbL/67xLP7Srfpt5m8YhOHGmWQ=";
+    # Avoid downloading heavy images in img directory
+    sparseCheckout = [
+      "alive_progress"
+      "tests"
+    ];
   };
 
   postInstall = ''
@@ -34,7 +39,10 @@ buildPythonPackage rec {
     graphemeu
   ];
 
-  pythonRelaxDeps = [ "about_time" ];
+  pythonRelaxDeps = [
+    "about_time"
+    "graphemeu"
+  ];
 
   nativeCheckInputs = [
     click
