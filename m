From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dt-schema: fix build with Meson libfdt
Date: Sat, 14 Nov 2026 15:31:09 +0000
Message-ID: <588238.patch.a5d14249d951@nixpkgs.nixlore.dev>
In-Reply-To: <588238@nixpkgs.nixlore.dev>
References: <588238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588238/commits/a5d14249d9515edcbc33f5ab8b59a8542eb34fb1
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/development/python-modules/dtschema/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index 38e019d39aa1..d969580b1447 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -26,6 +26,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools-scm ];
 
+  # dtc's Meson build installs libfdt without Python distribution metadata.
+  # The module is provided by libfdt below, but cannot be detected as pylibfdt.
+  pythonRemoveDeps = [ "pylibfdt" ];
+
   dependencies = [
     jsonschema
     rfc3987
@@ -33,7 +37,10 @@ buildPythonPackage (finalAttrs: {
     libfdt
   ];
 
-  pythonImportsCheck = [ "dtschema" ];
+  pythonImportsCheck = [
+    "dtschema"
+    "libfdt"
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
