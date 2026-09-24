From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixoscope: 0.1.0 -> 0.2.0
Date: Thu, 24 Sep 2026 09:41:11 +0000
Message-ID: <566455.patch.72de027eb032@nixpkgs.nixlore.dev>
In-Reply-To: <566455@nixpkgs.nixlore.dev>
References: <566455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566455/commits/72de027eb03274dac9829f4710afc31d29fa7d99
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixoscope/package.nix | 7 ++++---
 pkgs/top-level/python-packages.nix    | 2 ++
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixoscope/package.nix b/pkgs/by-name/ni/nixoscope/package.nix
index 4e38695677c6..09083e2ef7cb 100644
--- a/pkgs/by-name/ni/nixoscope/package.nix
+++ b/pkgs/by-name/ni/nixoscope/package.nix
@@ -8,22 +8,23 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "nixoscope";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "giomf";
     repo = "nixoscope";
     tag = "v${version}";
-    hash = "sha256-9w5+KgC1daxGZ0BEVX75bKExpdnzik5pFnOPGHLDtiQ=";
+    hash = "sha256-Q4WuRpI2CdZx/JLP9SbmI2mz71oU1Fcjw/czvXinH8c=";
   };
 
   build-system = with python3Packages; [
-    setuptools
+    hatchling
   ];
 
   dependencies = with python3Packages; [
     graphviz
+    mermaid-py
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0b60a05fbbe..3e4287fd5057 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10695,6 +10695,8 @@ self: super: with self; {
 
   merkletools = callPackage ../development/python-modules/merkletools { };
 
+  mermaid-py = callPackage ../development/python-modules/mermaid-py { };
+
   meross-iot = callPackage ../development/python-modules/meross-iot { };
 
   meshcat = callPackage ../development/python-modules/meshcat { };
