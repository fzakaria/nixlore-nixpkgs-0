From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scuba: remove pkgsStatic evaluation
Date: Mon, 30 Nov 2026 22:44:40 +0000
Message-ID: <595828.patch.5b47c0f9db39@nixpkgs.nixlore.dev>
In-Reply-To: <595828@nixpkgs.nixlore.dev>
References: <595828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595828/commits/5b47c0f9db39899417d5e06d6124d2d3933b96d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2accbc40ed33431bd683e7b7af94a1c7f414fa8d)
---
 pkgs/by-name/sc/scuba/package.nix | 34 ++++++++-----------------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
index 8f4e019babc2..92c9d2341855 100644
--- a/pkgs/by-name/sc/scuba/package.nix
+++ b/pkgs/by-name/sc/scuba/package.nix
@@ -4,32 +4,19 @@
   fetchFromGitHub,
   python3Packages,
 }:
-
-let
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "scuba";
   version = "2.14.2";
 
+  pyproject = true;
+
   src = fetchFromGitHub {
     owner = "JonathonReinhart";
     repo = "scuba";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-kYr7JyrwDDMJkazZ1cMZNkLo19stnOtc/gSp3nRWAuU=";
   };
 
-  # This must be built statically because scuba will execute unknown docker environments
-  scubainit = pkgsStatic.rustPlatform.buildRustPackage rec {
-    pname = "scubainit";
-    inherit src version;
-
-    sourceRoot = "${src.name}/scubainit";
-
-    cargoHash = "sha256-YUYo2B5hzzmDeNiWUC+198Qbz+JPgUJfpAqyPWAXTRA=";
-  };
-in
-python3Packages.buildPythonPackage rec {
-  pname = "scuba";
-  inherit src version;
-  pyproject = true;
-
   build-system = with python3Packages; [
     setuptools
   ];
@@ -43,7 +30,7 @@ python3Packages.buildPythonPackage rec {
     # Version detection fails
     # Patch in the version instead
     substituteInPlace scuba/version.py \
-      --replace-fail "__version__ = get_version()" "__version__ = \"${version}\""
+      --replace-fail "__version__ = get_version()" "__version__ = \"${finalAttrs.version}\""
 
     # Disable calling cargo through the make file
     # scubainit has already been built
@@ -51,18 +38,13 @@ python3Packages.buildPythonPackage rec {
       --replace-fail "check_call([\"make\"])" "pass"
   '';
 
-  preBuild = ''
-    # Link scubainit into the build tree
-    ln -s ${scubainit}/bin/scubainit scuba/scubainit
-  '';
-
   meta = {
     description = "Simple Container-Utilizing Build Apparatus";
     homepage = "https://github.com/JonathonReinhart/scuba";
-    changelog = "https://github.com/JonathonReinhart/scuba/releases/tag/${src.tag}";
+    changelog = "https://github.com/JonathonReinhart/scuba/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ tbaldwin ];
     mainProgram = "scuba";
   };
-}
+})
