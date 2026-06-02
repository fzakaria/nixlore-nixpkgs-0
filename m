From: "Daniel Unverricht" <daniel@unverricht.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-extensions.ms-python.vscode-python-envs: use platform-specific VSIX
Date: Tue, 02 Jun 2026 09:12:53 +0000
Message-ID: <527062.patch.5864e0df74dc@nixpkgs.nixlore.dev>
In-Reply-To: <527062@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062/commits/5864e0df74dcdc5c61ee8f5f99892ec8aef93c78
X-GitHub-Login: dunv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extension bundles a native `pet` (python-env-tools) helper used for
fast Python environment discovery. The generic marketplace VSIX resolves
to the win32-arm64 artifact, so only `pet.exe` was shipped and the helper
was unusable on every supported platform, leaving discovery degraded with
a "PET binary missing" warning.

Select the platform-specific VSIX per system so the matching native `pet`
binary ships on Linux and Darwin.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../ms-python.vscode-python-envs/default.nix  | 41 ++++++++++++++++---
 1 file changed, 35 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
index a0b49680da49..c7fc43b3d614 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
@@ -1,15 +1,38 @@
 {
+  stdenvNoCC,
   lib,
   vscode-utils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = {
-    name = "vscode-python-envs";
-    publisher = "ms-python";
-    version = "1.33.2026051501";
-    hash = "sha256-V5anlwzLt0V08HsO6TCBIUPD3VPhyohg7YnSc/1++GE=";
-  };
+  mktplcRef =
+    let
+      sources = {
+        "x86_64-linux" = {
+          arch = "linux-x64";
+          hash = "sha256-wIwNH57ABWXGHLzQWplrfdI075W/LXocscOJ0Pycev4=";
+        };
+        "aarch64-linux" = {
+          arch = "linux-arm64";
+          hash = "sha256-R4YLYHVeQOYvjaCJQajZ6+OPOqIWiCZjXmiAwfSJOFo=";
+        };
+        "x86_64-darwin" = {
+          arch = "darwin-x64";
+          hash = "sha256-t9XjC7oMd2Kpd8nXcdlnWB58A6NRU2hUA6g2c9IFaTw=";
+        };
+        "aarch64-darwin" = {
+          arch = "darwin-arm64";
+          hash = "sha256-PN4sV5qu+PhDB5TeDir51cmE3yYW1HdHRvE+950ty3k=";
+        };
+      };
+    in
+    {
+      name = "vscode-python-envs";
+      publisher = "ms-python";
+      version = "1.33.2026051501";
+    }
+    // sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
 
   meta = {
     description = "Provides a unified python environment experience";
@@ -19,5 +42,11 @@ vscode-utils.buildVscodeMarketplaceExtension {
     maintainers = with lib.maintainers; [
       Zocker1999NET
     ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
   };
 }
