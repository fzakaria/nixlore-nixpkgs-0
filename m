From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode-desktop: let it find zed-editor
Date: Mon, 23 Feb 2026 09:17:39 +0000
Message-ID: <493253.patch.0a5c0356036a@nixpkgs.nixlore.dev>
In-Reply-To: <493253@nixpkgs.nixlore.dev>
References: <493253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493253/commits/0a5c0356036a49436ee8b7e7f4cf5fefcd90e109
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround https://github.com/anomalyco/opencode/issues/14444.

With this change, OpenCode Desktop should be able to open the project in Zed for NixOS users.

@moduon MT-10900
---
 pkgs/by-name/op/opencode-desktop/package.nix | 1 +
 pkgs/by-name/op/opencode/package.nix         | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 8d9043bfe385..a646f9f651af 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -29,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     src
     node_modules
     patches
+    postPatch
     ;
 
   cargoRoot = "packages/desktop/src-tauri";
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index ecfba6332291..8fad93e8b5bb 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -11,6 +11,7 @@
   installShellFiles,
   versionCheckHook,
   writableTmpDirAsHomeHook,
+  zed-editor,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode";
@@ -86,6 +87,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     substituteInPlace packages/script/src/index.ts \
       --replace-fail 'throw new Error(`This script requires bun@''${expectedBunVersionRange}' \
                      'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
+
+    # HACK https://github.com/anomalyco/opencode/issues/14444
+    substituteInPlace packages/app/src/components/session/session-header.tsx \
+      --replace-fail  '{ id: "zed", label: "Zed", icon: "zed", openWith: "zed" },' \
+                      '{ id: "zed", label: "Zed", icon: "zed", openWith: ${builtins.toJSON zed-editor.meta.mainProgram} },'
   '';
 
   configurePhase = ''
