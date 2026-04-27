From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight: 2026.3.3 -> 2026.4.0
Date: Mon, 27 Apr 2026 19:16:38 +0000
Message-ID: <514147.patch.cafc06934eb2@nixpkgs.nixlore.dev>
In-Reply-To: <514147@nixpkgs.nixlore.dev>
References: <514147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514147/commits/cafc06934eb29765dbde88bc0da8e3f9abc82ccf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moonlight-mod/moonlight/compare/v2026.3.3...v2026.4.0

Changelog: https://raw.githubusercontent.com/moonlight-mod/moonlight/refs/tags/v2026.4.0/CHANGELOG.md
(cherry picked from commit 79ebfbdad56c64179606e617ed005fa1043bfb44)
---
 .../mo/moonlight/disable_updates.patch        | 20 +++++++++----------
 pkgs/by-name/mo/moonlight/package.nix         |  6 +++---
 2 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight/disable_updates.patch b/pkgs/by-name/mo/moonlight/disable_updates.patch
index 2d2429ac0cd8..64bc4b2ea36d 100644
--- a/pkgs/by-name/mo/moonlight/disable_updates.patch
+++ b/pkgs/by-name/mo/moonlight/disable_updates.patch
@@ -1,5 +1,5 @@
 diff --git i/packages/core-extensions/src/moonbase/host.ts w/packages/core-extensions/src/moonbase/host.ts
-index 6bb7b62..71b57b9 100644
+index ca78483..25716c9 100644
 --- i/packages/core-extensions/src/moonbase/host.ts
 +++ w/packages/core-extensions/src/moonbase/host.ts
 @@ -79,22 +79,9 @@ electron.app.whenReady().then(() => {
@@ -26,7 +26,7 @@ index 6bb7b62..71b57b9 100644
  
        entries.splice(i + 1, 0, {
 diff --git i/packages/core-extensions/src/moonbase/native.ts w/packages/core-extensions/src/moonbase/native.ts
-index 51e347c..a6bdc58 100644
+index 9cccb0c..58e3e06 100644
 --- i/packages/core-extensions/src/moonbase/native.ts
 +++ w/packages/core-extensions/src/moonbase/native.ts
 @@ -39,24 +39,7 @@ export default function getNatives(): MoonbaseNatives {
@@ -56,15 +56,14 @@ index 51e347c..a6bdc58 100644
  
      async updateMoonlight(overrideBranch?: MoonlightBranch) {
 diff --git i/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx w/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx
-index 49d7fcb..a65b57c 100644
+index a4aee57..ce564bb 100644
 --- i/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx
 +++ w/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx
-@@ -107,16 +107,6 @@ function ArrayFormItem({ config }: { config: "repositories" | "devSearchPaths" }
- export default function ConfigPage() {
+@@ -80,14 +80,6 @@ export default function ConfigPage() {
    return (
      <ErrorBoundary>
--      <div className={Margins.marginTop20}>
--        <FormSwitch
+       <Stack direction="vertical" gap={16}>
+-        <Switch
 -          checked={MoonbaseSettingsStore.getExtensionConfigRaw<boolean>("moonbase", "updateChecking", true) ?? true}
 -          onChange={(value: boolean) => {
 -            MoonbaseSettingsStore.setExtensionConfig("moonbase", "updateChecking", value);
@@ -72,7 +71,6 @@ index 49d7fcb..a65b57c 100644
 -          label="Automatic update checking"
 -          description="Checks for updates to moonlight"
 -        />
--      </div>
-       <FormItem title="Repositories">
-         <FormText className={Margins.marginBottom4}>A list of remote repositories to display extensions from</FormText>
-         <ArrayFormItem config="repositories" />
+         <ArrayFormItem
+           label="Repositories"
+           description="A list of remote repositories to display extensions from"
diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
index 7e317a0915cb..fc5d45400dc7 100644
--- a/pkgs/by-name/mo/moonlight/package.nix
+++ b/pkgs/by-name/mo/moonlight/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "moonlight";
-  version = "2026.3.3";
+  version = "2026.4.0";
 
   src = fetchFromGitHub {
     owner = "moonlight-mod";
     repo = "moonlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hGyUoAR0Pv6mkImRDlrnfYAucgJwg2phj6moxewf3aY=";
+    hash = "sha256-jbIdFHPomN0zD2I6UoClofvSNVdOqpf0nM1s5pbn7ew=";
   };
 
   nativeBuildInputs = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 3;
-    hash = "sha256-1jGEzTPPlwAFDKPbH92HvYg4rzFrUJLqhZRMNS+H6GI=";
+    hash = "sha256-veZx/b+cvpcRh1xXO8Y34dJtY2cgncqVSYYywb85Geo=";
   };
 
   env = {
