From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ggshield: 1.40.0 -> 1.44.1
Date: Sun, 09 Nov 2025 16:16:51 +0000
Message-ID: <460093.patch.a53ea4159758@nixpkgs.nixlore.dev>
In-Reply-To: <460093@nixpkgs.nixlore.dev>
References: <460093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460093/commits/a53ea4159758dc9ba950d9fec848ecf85c4e7520
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GitGuardian/ggshield/blob/v1.44.1/CHANGELOG.md
---
 pkgs/tools/security/ggshield/default.nix | 9 +++++----
 pkgs/top-level/all-packages.nix          | 4 +---
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/security/ggshield/default.nix b/pkgs/tools/security/ggshield/default.nix
index a197f7e3f85c..bbd189258bb0 100644
--- a/pkgs/tools/security/ggshield/default.nix
+++ b/pkgs/tools/security/ggshield/default.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ggshield";
-  version = "1.40.0";
+  version = "1.44.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GitGuardian";
     repo = "ggshield";
     tag = "v${version}";
-    hash = "sha256-Y42MBRyjPljUAGTwhH2FS8drUAceuJse8Qd1GbctWQs=";
+    hash = "sha256-PHCrUzZmpjZMAfKinBYahhwQFjByaIQ/2udSqoGMmdU=";
   };
 
   pythonRelaxDeps = true;
@@ -22,7 +22,6 @@ python3.pkgs.buildPythonApplication rec {
   build-system = with python3.pkgs; [ pdm-backend ];
 
   dependencies = with python3.pkgs; [
-    appdirs
     charset-normalizer
     click
     cryptography
@@ -37,6 +36,8 @@ python3.pkgs.buildPythonApplication rec {
     requests
     rich
     truststore
+    typing-extensions
+    urllib3
   ];
 
   nativeCheckInputs = [
@@ -49,7 +50,7 @@ python3.pkgs.buildPythonApplication rec {
     pytest-mock
     pytest-voluptuous
     pytestCheckHook
-    snapshottest
+    syrupy
     vcrpy
   ]);
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a89aeaffa4e..da478d44ac62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2779,9 +2779,7 @@ with pkgs;
 
   gawkInteractive = gawk.override { interactive = true; };
 
-  ggshield = callPackage ../tools/security/ggshield {
-    python3 = python311;
-  };
+  ggshield = callPackage ../tools/security/ggshield { };
 
   gibberish-detector = with python3Packages; toPythonApplication gibberish-detector;
 
