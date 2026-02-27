From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extension-update: replace nodePackages.semver
Date: Fri, 27 Feb 2026 01:18:04 +0000
Message-ID: <494542.patch.1239c726a3b7@nixpkgs.nixlore.dev>
In-Reply-To: <494542@nixpkgs.nixlore.dev>
References: <494542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494542/commits/1239c726a3b79f2e749c35095ea664bcb9b445ed
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses https://python-semver.readthedocs.io/en/latest/index.html instead,
which is a python library that allows us to remove this dependency.
---
 .../vscode_extension_update.py                | 24 ++++++-------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py b/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
index 9859c4d3d430..853a89366142 100755
--- a/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
+++ b/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p nix python3 python3Packages.loguru nodePackages.semver vsce nix-update gitMinimal coreutils common-updater-scripts
+#! nix-shell -i python3 -p nix python3 python3Packages.loguru python3Packages.semver vsce nix-update gitMinimal coreutils common-updater-scripts
 
 import argparse
 import json
@@ -11,6 +11,7 @@ from pathlib import Path
 from typing import Optional
 
 from loguru import logger
+from semver.version import Version
 
 
 class VSCodeExtensionUpdater:
@@ -275,16 +276,12 @@ class VSCodeExtensionUpdater:
                 engine_version_constraint = self.replace_version_symbol(
                     engine_version_constraint
                 )
-                try:
-                    self.execute_command([
-                        "semver",
-                        self.target_vscode_version,
-                        "-r",
-                        engine_version_constraint,
-                    ])
+                if Version.parse(self.target_vscode_version).match(
+                    engine_version_constraint
+                ):
                     logger.info(f"Compatible version found: {candidate_version}")
                     return candidate_version
-                except (ValueError, subprocess.CalledProcessError):
+                else:
                     logger.debug(
                         f"Version {candidate_version} is not compatible with VSCode {self.target_vscode_version} (constraint: {engine_version_constraint})."
                     )
@@ -412,14 +409,7 @@ class VSCodeExtensionUpdater:
             available_versions,
             self.get_target_platform(self.nix_vscode_extension_platforms[0]),
         )
-        try:
-            self.execute_command([
-                "semver",
-                self.current_version,
-                "-r",
-                f"<{self.new_version}",
-            ])
-        except subprocess.CalledProcessError:
+        if not Version.parse(self.current_version).match(f"<{self.new_version}"):
             logger.info("Already up to date or new version is older!")
             sys.exit(0)
         for i, system in enumerate(self.nix_vscode_extension_platforms):
