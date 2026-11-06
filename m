From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] appdaemon: 4.5.13 -> 4.5.15
Date: Fri, 06 Nov 2026 04:39:25 +0000
Message-ID: <583864.patch.eef39cc98df1@nixpkgs.nixlore.dev>
In-Reply-To: <583864@nixpkgs.nixlore.dev>
References: <583864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583864/commits/eef39cc98df1a2f8679cd233a145db4c5c451114
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AppDaemon/appdaemon/compare/4.5.13...4.5.15

Changelog: https://github.com/AppDaemon/appdaemon/blob/4.5.15/docs/HISTORY.md
---
 pkgs/by-name/ap/appdaemon/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ap/appdaemon/package.nix b/pkgs/by-name/ap/appdaemon/package.nix
index da786fbcef6f..3e6302fe2352 100644
--- a/pkgs/by-name/ap/appdaemon/package.nix
+++ b/pkgs/by-name/ap/appdaemon/package.nix
@@ -2,32 +2,33 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "appdaemon";
-  version = "4.5.13";
+  version = "4.5.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppDaemon";
     repo = "appdaemon";
     tag = version;
-    hash = "sha256-uVlrLyj8GZo1T8AKBxpVTPPqUrwxmyMbgaopmEGZiR4=";
+    hash = "sha256-GoKYaMCwfZ8tKsyrNDQN5OeptkAuct90ziXO9MxU2FA=";
   };
 
-  pythonRelaxDeps = true;
+  nativeBuildInputs = [
+    python3Packages.pyprojectVersionPatchHook
+  ];
 
-  build-system = [ python3Packages.setuptools ];
+  build-system = [ python3Packages.uv-build ];
 
   dependencies = with python3Packages; [
     aiohttp
     aiohttp-jinja2
     astral
     bcrypt
-    deepdiff
     feedparser
-    iso8601
     paho-mqtt
     pid
     pydantic
@@ -42,10 +43,9 @@ python3Packages.buildPythonApplication rec {
     tomli-w
   ];
 
-  # no tests implemented
-  checkPhase = ''
-    $out/bin/appdaemon -v | grep -q "${version}"
-  '';
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
 
   meta = {
     description = "Sandboxed Python execution environment for writing automation apps for Home Assistant";
