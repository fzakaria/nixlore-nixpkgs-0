From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appdaemon: 4.5.15 -> 4.5.16
Date: Fri, 13 Nov 2026 22:46:25 +0000
Message-ID: <587872.patch.fa690fbd5bee@nixpkgs.nixlore.dev>
In-Reply-To: <587872@nixpkgs.nixlore.dev>
References: <587872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587872/commits/fa690fbd5beedd95cb75781a870743080c1c613d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AppDaemon/appdaemon/compare/4.5.15...4.5.16

Changelog: https://github.com/AppDaemon/appdaemon/blob/4.5.16/docs/HISTORY.md
---
 pkgs/by-name/ap/appdaemon/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ap/appdaemon/package.nix b/pkgs/by-name/ap/appdaemon/package.nix
index 9ba234a3f7b6..499bb9021883 100644
--- a/pkgs/by-name/ap/appdaemon/package.nix
+++ b/pkgs/by-name/ap/appdaemon/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "appdaemon";
-  version = "4.5.15";
+  version = "4.5.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppDaemon";
     repo = "appdaemon";
     tag = finalAttrs.version;
-    hash = "sha256-GoKYaMCwfZ8tKsyrNDQN5OeptkAuct90ziXO9MxU2FA=";
+    hash = "sha256-eXV2tY91HyfiPCmmB9x4RP5sbBqn+85g3ZhG4Cm3szA=";
   };
 
   postPatch = ''
@@ -22,10 +22,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "uv_build>=0.9.26,<0.13.0" "uv_build"
   '';
 
-  nativeBuildInputs = [
-    python3Packages.pyprojectVersionPatchHook
-  ];
-
   build-system = [ python3Packages.uv-build ];
 
   dependencies = with python3Packages; [
