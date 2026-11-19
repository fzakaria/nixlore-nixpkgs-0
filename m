From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gvm-tools: modernize
Date: Thu, 19 Nov 2026 11:36:50 +0000
Message-ID: <590395.patch.f02d6292e131@nixpkgs.nixlore.dev>
In-Reply-To: <590395@nixpkgs.nixlore.dev>
References: <590395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590395/commits/f02d6292e13176993160211d8a19fcd95e16e890
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gvm-tools/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gvm-tools/default.nix b/pkgs/development/python-modules/gvm-tools/default.nix
index eebb00664798..b7f5409943ff 100644
--- a/pkgs/development/python-modules/gvm-tools/default.nix
+++ b/pkgs/development/python-modules/gvm-tools/default.nix
@@ -12,6 +12,8 @@ buildPythonPackage (finalAttrs: {
   version = "26.1.2";
   pyproject = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "gvm-tools";
@@ -19,13 +21,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Pqhgfo0TaGZk9dz5yCQ3CP208rMKx/DxSIQdQ3I/Nvc=";
   };
 
-  __darwinAllowLocalNetworking = true;
-
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
   propagatedBuildInputs = [ python-gvm ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  dependencies = [ pytestCheckHook ];
 
   disabledTests = [
     # Don't test sending
