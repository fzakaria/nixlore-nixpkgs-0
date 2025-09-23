From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pip-audit: override cyclonedx-python-lib
Date: Tue, 23 Sep 2025 12:17:37 +0000
Message-ID: <445524.patch.159f75fe6d82@nixpkgs.nixlore.dev>
In-Reply-To: <445524@nixpkgs.nixlore.dev>
References: <445524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445524/commits/159f75fe6d829475803e27360cfe09e26a1f6e58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pip-audit/package.nix | 28 +++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pi/pip-audit/package.nix b/pkgs/by-name/pi/pip-audit/package.nix
index 2f4e7b3d56d3..b7da862fb0db 100644
--- a/pkgs/by-name/pi/pip-audit/package.nix
+++ b/pkgs/by-name/pi/pip-audit/package.nix
@@ -4,7 +4,25 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+let
+  py = python3.override {
+    packageOverrides = self: super: {
+
+      # Requires cyclonedx-python-lib <10.0.0
+      cyclonedx-python-lib = super.cyclonedx-python-lib.overridePythonAttrs (oldAttrs: rec {
+        version = "9.1.0";
+        src = fetchFromGitHub {
+          owner = "CycloneDX";
+          repo = "cyclonedx-python-lib";
+          tag = "v${version}";
+          hash = "sha256-XnRyE+C29W+rKrJop15jMNAXfAOdty877fKluhmEqIc=";
+        };
+      });
+    };
+  };
+in
+
+py.pkgs.buildPythonApplication rec {
   pname = "pip-audit";
   version = "2.9.0";
   pyproject = true;
@@ -16,12 +34,10 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-j8ZKqE7PEwaCTUNnJunqM0A2eyuWfx8zG5i3nmZERow=";
   };
 
-  pythonRelaxDeps = [ "cyclonedx-python-lib" ];
-
-  build-system = with python3.pkgs; [ flit-core ];
+  build-system = with py.pkgs; [ flit-core ];
 
   dependencies =
-    with python3.pkgs;
+    with py.pkgs;
     [
       cachecontrol
       cyclonedx-python-lib
@@ -35,7 +51,7 @@ python3.pkgs.buildPythonApplication rec {
     ]
     ++ cachecontrol.optional-dependencies.filecache;
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with py.pkgs; [
     pretend
     pytestCheckHook
   ];
