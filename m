From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openttd-nml: modernise
Date: Tue, 30 Jun 2026 05:46:57 +0000
Message-ID: <536900.patch.fede1fc3ca3e@nixpkgs.nixlore.dev>
In-Reply-To: <536900@nixpkgs.nixlore.dev>
References: <536900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536900/commits/fede1fc3ca3e9f2d5dee6d0118c780eaa98948ad
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd-nml/package.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/openttd-nml/package.nix b/pkgs/by-name/op/openttd-nml/package.nix
index fb0dfa20d057..b8a62b4f8c02 100644
--- a/pkgs/by-name/op/openttd-nml/package.nix
+++ b/pkgs/by-name/op/openttd-nml/package.nix
@@ -1,14 +1,16 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  python3Packages,
   versionCheckHook,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "openttd-nml";
   version = "0.9.0";
-  format = "setuptools";
+  pyproject = true;
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "OpenTTD";
@@ -17,18 +19,24 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-FVGjXh04uHZM9vZNzjdYEk4ClMR9t0kl44JePrUGx84=";
   };
 
+  build-system = [
+    python3Packages.setuptools
+  ];
+
   postPatch = ''
     echo 'version = "${finalAttrs.version}"' > nml/__version__.py
+
+    # Ply's source code is vendored.
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools", "ply"' '"setuptools"'
   '';
 
-  propagatedBuildInputs = with python3.pkgs; [
-    pillow
+  dependencies = [
+    python3Packages.pillow
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  doInstallCheck = true;
-
   meta = {
     changelog = "https://github.com/OpenTTD/nml/releases/tag/${finalAttrs.version}";
     homepage = "https://github.com/OpenTTD/nml";
