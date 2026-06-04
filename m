From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "buildHomeAssistantComponent: migrate packaging dependency into setup hook"
Date: Thu, 04 Jun 2026 14:19:22 +0000
Message-ID: <527984.patch.733afeda9402@nixpkgs.nixlore.dev>
In-Reply-To: <527984@nixpkgs.nixlore.dev>
References: <527984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527984/commits/733afeda9402313823f5a5b814e8e9c3ea86859b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cd73a72ce9ddd6007e94375ea214a25930a1ac37.

This did not have the intended effect and packaging can't be found in
some cases.
---
 .../home-assistant/build-custom-component/default.nix | 11 +++++++----
 .../manifest-requirements-check-hook.nix              |  1 -
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/default.nix b/pkgs/servers/home-assistant/build-custom-component/default.nix
index 4e53ae9d56a5..98fe5115a14d 100644
--- a/pkgs/servers/home-assistant/build-custom-component/default.nix
+++ b/pkgs/servers/home-assistant/build-custom-component/default.nix
@@ -52,10 +52,13 @@ lib.extendMkDerivation {
         runHook postInstall
       '';
 
-      nativeBuildInputs = [
-        manifestRequirementsCheckHook
-      ]
-      ++ (args.nativeBuildInputs or [ ]);
+      nativeBuildInputs =
+        with home-assistant.python3Packages;
+        [
+          manifestRequirementsCheckHook
+          packaging
+        ]
+        ++ (args.nativeBuildInputs or [ ]);
 
       passthru = {
         isHomeAssistantComponent = true;
diff --git a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix
index 90faa79d7bbf..bb091bd0e1b4 100644
--- a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix
+++ b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix
@@ -6,7 +6,6 @@
 
 makeSetupHook {
   name = "manifest-check-hook";
-  propagatedNativeBuildInputs = [ python3Packages.packaging ];
   substitutions = {
     pythonCheckInterpreter = python3Packages.python.interpreter;
     checkManifest = ./check_manifest.py;
