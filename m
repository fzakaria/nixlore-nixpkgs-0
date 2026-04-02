From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docstrfmt: 1.11.0 -> 2.0.2
Date: Thu, 02 Apr 2026 00:22:28 +0000
Message-ID: <505862.patch.633f9c7ece87@nixpkgs.nixlore.dev>
In-Reply-To: <505862@nixpkgs.nixlore.dev>
References: <505862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505862/commits/633f9c7ece879d3350c83cef4d4699881745699d
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docstrfmt/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docstrfmt/package.nix b/pkgs/by-name/do/docstrfmt/package.nix
index 9cb6d2e0a05c..2aeb29fae8fb 100644
--- a/pkgs/by-name/do/docstrfmt/package.nix
+++ b/pkgs/by-name/do/docstrfmt/package.nix
@@ -6,29 +6,38 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "docstrfmt";
-  version = "1.11.0";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LilSpazJoekp";
     repo = "docstrfmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5Yx+omXZSlpJSzA4dTY/JdfmHQshM7qI++OVvqYg1jc=";
+    hash = "sha256-N2uPFOdDvAUL9eV4kn8MYM6OTMWJm24inlyY+k9Eqm8=";
   };
 
   build-system = [
     python3.pkgs.flit-core
   ];
 
+  pythonRelaxDeps = [
+    # https://github.com/LilSpazJoekp/docstrfmt/issues/186
+    "types-docutils"
+  ];
+
   dependencies = with python3.pkgs; [
     black
     click
+    coverage
     docutils
+    docutils-stubs
     libcst
     platformdirs
+    roman
     sphinx
     tabulate
-    toml
+    tomli
+    types-docutils
   ];
 
   nativeCheckInputs = with python3.pkgs; [
