From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appdaemon: use finalAttrs
Date: Fri, 06 Nov 2026 04:39:26 +0000
Message-ID: <583864.patch.37075c3a5b80@nixpkgs.nixlore.dev>
In-Reply-To: <583864@nixpkgs.nixlore.dev>
References: <583864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583864/commits/37075c3a5b80a4ac61217e98c6df7520e4510c39
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appdaemon/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/appdaemon/package.nix b/pkgs/by-name/ap/appdaemon/package.nix
index 3e6302fe2352..2772437cc63c 100644
--- a/pkgs/by-name/ap/appdaemon/package.nix
+++ b/pkgs/by-name/ap/appdaemon/package.nix
@@ -5,7 +5,7 @@
   versionCheckHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "appdaemon";
   version = "4.5.15";
   pyproject = true;
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "AppDaemon";
     repo = "appdaemon";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-GoKYaMCwfZ8tKsyrNDQN5OeptkAuct90ziXO9MxU2FA=";
   };
 
@@ -51,8 +51,8 @@ python3Packages.buildPythonApplication rec {
     description = "Sandboxed Python execution environment for writing automation apps for Home Assistant";
     mainProgram = "appdaemon";
     homepage = "https://github.com/AppDaemon/appdaemon";
-    changelog = "https://github.com/AppDaemon/appdaemon/blob/${version}/docs/HISTORY.md";
+    changelog = "https://github.com/AppDaemon/appdaemon/blob/${finalAttrs.version}/docs/HISTORY.md";
     license = lib.licenses.mit;
     teams = [ lib.teams.home-assistant ];
   };
-}
+})
