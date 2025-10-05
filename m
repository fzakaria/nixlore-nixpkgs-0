From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight: 1.3.28 -> 1.3.30
Date: Sun, 05 Oct 2025 14:17:56 +0000
Message-ID: <448867.patch.3fb2ed825da1@nixpkgs.nixlore.dev>
In-Reply-To: <448867@nixpkgs.nixlore.dev>
References: <448867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448867/commits/3fb2ed825da1b6b425083586a6b75fd857aae217
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moonlight-mod/moonlight/compare/v1.3.28...v1.3.30

Changelog: https://raw.githubusercontent.com/moonlight-mod/moonlight/refs/tags/v1.3.30/CHANGELOG.md
(cherry picked from commit feddca15ba00c7881f22d3c509116dd8b8197c36)
---
 .../mo/moonlight/disable_updates.patch        | 44 +++++++++----------
 pkgs/by-name/mo/moonlight/package.nix         |  6 +--
 2 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight/disable_updates.patch b/pkgs/by-name/mo/moonlight/disable_updates.patch
index 10a76daad274..a460c2d844d7 100644
--- a/pkgs/by-name/mo/moonlight/disable_updates.patch
+++ b/pkgs/by-name/mo/moonlight/disable_updates.patch
@@ -1,7 +1,7 @@
-diff --git a/packages/core-extensions/src/moonbase/host.ts b/packages/core-extensions/src/moonbase/host.ts
-index 8903f41..e5c8709 100644
---- a/packages/core-extensions/src/moonbase/host.ts
-+++ b/packages/core-extensions/src/moonbase/host.ts
+diff --git i/packages/core-extensions/src/moonbase/host.ts w/packages/core-extensions/src/moonbase/host.ts
+index 6bb7b62..71b57b9 100644
+--- i/packages/core-extensions/src/moonbase/host.ts
++++ w/packages/core-extensions/src/moonbase/host.ts
 @@ -79,22 +79,9 @@ electron.app.whenReady().then(() => {
  
      if (!entries.find((e) => e.label === "moonlight")) {
@@ -25,10 +25,10 @@ index 8903f41..e5c8709 100644
        options.push({ label: "About", click: showAbout });
  
        entries.splice(i + 1, 0, {
-diff --git a/packages/core-extensions/src/moonbase/native.ts b/packages/core-extensions/src/moonbase/native.ts
+diff --git i/packages/core-extensions/src/moonbase/native.ts w/packages/core-extensions/src/moonbase/native.ts
 index c6e068f..0adc765 100644
---- a/packages/core-extensions/src/moonbase/native.ts
-+++ b/packages/core-extensions/src/moonbase/native.ts
+--- i/packages/core-extensions/src/moonbase/native.ts
++++ w/packages/core-extensions/src/moonbase/native.ts
 @@ -39,24 +39,7 @@ export default function getNatives(): MoonbaseNatives {
  
    return {
@@ -55,24 +55,24 @@ index c6e068f..0adc765 100644
      },
  
      async updateMoonlight(overrideBranch?: MoonlightBranch) {
-diff --git a/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx b/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx
-index 302c610..2db7ecd 100644
---- a/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx
-+++ b/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx
-@@ -108,16 +108,6 @@ function ArrayFormItem({ config }: { config: "repositories" | "devSearchPaths" }
+diff --git i/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx w/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx
+index 133a98f..9414e7a 100644
+--- i/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx
++++ w/packages/core-extensions/src/moonbase/webpackModules/ui/config/index.tsx
+@@ -106,16 +106,6 @@ function ArrayFormItem({ config }: { config: "repositories" | "devSearchPaths" }
  export default function ConfigPage() {
    return (
      <>
--      <FormSwitch
--        className={Margins.marginTop20}
--        value={MoonbaseSettingsStore.getExtensionConfigRaw<boolean>("moonbase", "updateChecking", true) ?? true}
--        onChange={(value: boolean) => {
--          MoonbaseSettingsStore.setExtensionConfig("moonbase", "updateChecking", value);
--        }}
--        note="Checks for updates to moonlight"
--      >
--        Automatic update checking
--      </FormSwitch>
+-      <div className={Margins.marginTop20}>
+-        <FormSwitch
+-          checked={MoonbaseSettingsStore.getExtensionConfigRaw<boolean>("moonbase", "updateChecking", true) ?? true}
+-          onChange={(value: boolean) => {
+-            MoonbaseSettingsStore.setExtensionConfig("moonbase", "updateChecking", value);
+-          }}
+-          label="Automatic update checking"
+-          description="Checks for updates to moonlight"
+-        />
+-      </div>
        <FormItem title="Repositories">
          <FormText className={Margins.marginBottom4}>A list of remote repositories to display extensions from</FormText>
          <ArrayFormItem config="repositories" />
diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
index 719d405da731..7d17489e5720 100644
--- a/pkgs/by-name/mo/moonlight/package.nix
+++ b/pkgs/by-name/mo/moonlight/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "moonlight";
-  version = "1.3.28";
+  version = "1.3.30";
 
   src = fetchFromGitHub {
     owner = "moonlight-mod";
     repo = "moonlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aLjHKVWkb9XHyoMmDBxLG2Ycg4CJFeieLdEg3CWeIwk=";
+    hash = "sha256-H8dngrWspbfis0l7YZaVkselIXVpYN3XWBkbwCEBwxg=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     buildInputs = [ nodejs_22 ];
 
     fetcherVersion = 2;
-    hash = "sha256-DvSBiUkIQbDkdgfHBw9h1odo3ApZq+emBDkbcQnx6NA=";
+    hash = "sha256-hPEUb+wiHjGOgbaBu5QCFKsGV93d+GuoYMCFRR+afgI=";
   };
 
   env = {
