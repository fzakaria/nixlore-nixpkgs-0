From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extension-update: accept X.Y vscode.version
Date: Tue, 17 Nov 2026 07:03:24 +0000
Message-ID: <589363.patch.eec3d91768a4@nixpkgs.nixlore.dev>
In-Reply-To: <589363@nixpkgs.nixlore.dev>
References: <589363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589363/commits/eec3d91768a4632341d60fd876863ee653ff2186
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vscode.version is set to X.Y for some releases (currently "1.146";
vscode.nix pads it to X.Y.Z only for the download URL). Since
1239c726a3b7 the engine compatibility check parses it with strict
semver, so every update crashes with:

  ValueError: 1.146 is not valid SemVer string

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../vs/vscode-extension-update/vscode_extension_update.py  | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py b/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
index 3e79de7f1b4a..ccd9f9989396 100755
--- a/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
+++ b/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
@@ -297,9 +297,10 @@ class VSCodeExtensionUpdater:
                 engine_version_constraint = self.replace_version_symbol(
                     engine_version_constraint
                 )
-                if Version.parse(self.target_vscode_version).match(
-                    engine_version_constraint
-                ):
+                # vscode.version is X.Y for some releases (see vscode.nix downloadVersion)
+                if Version.parse(
+                    self.target_vscode_version, optional_minor_and_patch=True
+                ).match(engine_version_constraint):
                     logger.info(f"Compatible version found: {candidate_version}")
                     return candidate_version
                 else:
