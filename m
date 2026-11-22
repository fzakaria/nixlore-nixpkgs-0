From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xed: use top-level mbuild
Date: Sun, 22 Nov 2026 23:55:50 +0000
Message-ID: <591913.patch.4eabd545e727@nixpkgs.nixlore.dev>
In-Reply-To: <591913@nixpkgs.nixlore.dev>
References: <591913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591913/commits/4eabd545e72743675ab2d50b09b63130fe331d77
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xed/package.nix | 34 ++-------------------------------
 1 file changed, 2 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/xe/xed/package.nix b/pkgs/by-name/xe/xed/package.nix
index 70287cde33f8..2c909af1840d 100644
--- a/pkgs/by-name/xe/xed/package.nix
+++ b/pkgs/by-name/xe/xed/package.nix
@@ -2,36 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  python3Packages,
+  mbuild,
   llvmPackages,
   installShellFiles,
   nix-update-script,
 }:
 
-let
-  # mbuild is a custom build system used only to build xed
-  mbuild = python3Packages.buildPythonPackage rec {
-    pname = "mbuild";
-    version = "2024.11.04";
-    pyproject = true;
-
-    src = fetchFromGitHub {
-      owner = "intelxed";
-      repo = "mbuild";
-      tag = "v${version}";
-      hash = "sha256-iQVykBG3tEPxI1HmqBkvO1q+K8vi64qBfVC63/rcTOk=";
-    };
-
-    build-system = with python3Packages; [ setuptools ];
-
-    meta = {
-      description = "Python-based build system used for building XED";
-      homepage = "https://github.com/intelxed/mbuild";
-      license = lib.licenses.asl20;
-    };
-  };
-
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xed";
   version = "2026.07.15";
@@ -79,13 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    inherit mbuild;
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "mbuild"
-      ];
-    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
