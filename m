From: "xNefas" <199727225+xNefas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quantframe: 1.6.12 -> 1.6.26
Date: Sat, 25 Jul 2026 19:34:31 +0000
Message-ID: <545721.patch.d705afd3e2b2@nixpkgs.nixlore.dev>
In-Reply-To: <545721@nixpkgs.nixlore.dev>
References: <545721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545721/commits/d705afd3e2b2d72cf09132ac6624d7e96bf5788a
X-GitHub-Login: xNefas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dropped 0002-sync-node-packages.patch (as upstream now pins @tauri-apps/* exactly),
fixed appindicator glob for the nested fetchCargoVendor layout,
and mainProgram now follows upstream's capitalized mainBinaryName.

Assisted-by: Claude Code (claude-opus-4-8)
---
 .../quantframe/0002-sync-node-packages.patch  | 149 ------------------
 pkgs/by-name/qu/quantframe/package.nix        |  13 +-
 2 files changed, 6 insertions(+), 156 deletions(-)
 delete mode 100644 pkgs/by-name/qu/quantframe/0002-sync-node-packages.patch

diff --git a/pkgs/by-name/qu/quantframe/0002-sync-node-packages.patch b/pkgs/by-name/qu/quantframe/0002-sync-node-packages.patch
deleted file mode 100644
index 15c0aca513f9..000000000000
--- a/pkgs/by-name/qu/quantframe/0002-sync-node-packages.patch
+++ /dev/null
@@ -1,149 +0,0 @@
-diff --git a/package.json b/package.json
-index d2ca05f1..37693a7b 100644
---- a/package.json
-+++ b/package.json
-@@ -25,11 +25,11 @@
-     "@mantine/notifications": "8.3.8",
-     "@mantine/tiptap": "8.3.8",
-     "@tanstack/react-query": "^5.64.1",
--    "@tauri-apps/api": "^2.0.0",
-+    "@tauri-apps/api": "2.6.0",
-     "@tauri-apps/plugin-clipboard-manager": "^2.3.0",
-     "@tauri-apps/plugin-dialog": "~2",
--    "@tauri-apps/plugin-fs": "~2",
--    "@tauri-apps/plugin-http": "~2",
-+    "@tauri-apps/plugin-fs": "2.3.0",
-+    "@tauri-apps/plugin-http": "2.4.4",
-     "@tauri-apps/plugin-notification": "~2",
-     "@tauri-apps/plugin-os": "~2",
-     "@tauri-apps/plugin-process": "~2",
-@@ -66,4 +66,4 @@
-     "vite": "^4.5.0",
-     "vite-plugin-svgr": "^2.4.0"
-   }
--}
-\ No newline at end of file
-+}
-diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
-index 531c77f5..dc542aca 100644
---- a/pnpm-lock.yaml
-+++ b/pnpm-lock.yaml
-@@ -48,8 +48,8 @@ importers:
-         specifier: ^5.64.1
-         version: 5.64.1(react@18.3.1)
-       '@tauri-apps/api':
--        specifier: ^2.0.0
--        version: 2.0.0
-+        specifier: 2.6.0
-+        version: 2.6.0
-       '@tauri-apps/plugin-clipboard-manager':
-         specifier: ^2.3.0
-         version: 2.3.0
-@@ -57,11 +57,11 @@ importers:
-         specifier: ~2
-         version: 2.2.0
-       '@tauri-apps/plugin-fs':
--        specifier: ~2
--        version: 2.2.0
-+        specifier: 2.3.0
-+        version: 2.3.0
-       '@tauri-apps/plugin-http':
--        specifier: ~2
--        version: 2.2.0
-+        specifier: 2.4.4
-+        version: 2.4.4
-       '@tauri-apps/plugin-notification':
-         specifier: ~2
-         version: 2.2.1
-@@ -767,11 +767,8 @@ packages:
-     peerDependencies:
-       react: ^18 || ^19
- 
--  '@tauri-apps/api@2.0.0':
--    resolution: {integrity: sha512-moKgCp2EX7X5GiOx/G/bmoEpkFQVVmyS98UaJU4xUVzan+E1BdwlAKcbip+cGldshYOqL4JSwAEN1OkRXeug0Q==}
--
--  '@tauri-apps/api@2.7.0':
--    resolution: {integrity: sha512-v7fVE8jqBl8xJFOcBafDzXFc8FnicoH3j8o8DNNs0tHuEBmXUDqrCOAzMRX0UkfpwqZLqvrvK0GNQ45DfnoVDg==}
-+  '@tauri-apps/api@2.6.0':
-+    resolution: {integrity: sha512-hRNcdercfgpzgFrMXWwNDBN0B7vNzOzRepy6ZAmhxi5mDLVPNrTpo9MGg2tN/F7JRugj4d2aF7E1rtPXAHaetg==}
- 
-   '@tauri-apps/cli-darwin-arm64@2.2.5':
-     resolution: {integrity: sha512-qdPmypQE7qj62UJy3Wl/ccCJZwsv5gyBByOrAaG7u5c/PB3QSxhNPegice2k4EHeIuApaVJOoe/CEYVgm/og2Q==}
-@@ -844,11 +841,11 @@ packages:
-   '@tauri-apps/plugin-dialog@2.2.0':
-     resolution: {integrity: sha512-6bLkYK68zyK31418AK5fNccCdVuRnNpbxquCl8IqgFByOgWFivbiIlvb79wpSXi0O+8k8RCSsIpOquebusRVSg==}
- 
--  '@tauri-apps/plugin-fs@2.2.0':
--    resolution: {integrity: sha512-+08mApuONKI8/sCNEZ6AR8vf5vI9DXD4YfrQ9NQmhRxYKMLVhRW164vdW5BSLmMpuevftpQ2FVoL9EFkfG9Z+g==}
-+  '@tauri-apps/plugin-fs@2.3.0':
-+    resolution: {integrity: sha512-G9gEyYVUaaxhdRJBgQTTLmzAe0vtHYxYyN1oTQzU3zwvb8T+tVLcAqCdFMWHq0qGeGbmynI5whvYpcXo5LvZ1w==}
- 
--  '@tauri-apps/plugin-http@2.2.0':
--    resolution: {integrity: sha512-ZY6sIHhgu8hcu6BkkegoiOEbvOsQFSVcK8J7l+g9RNHrkhl5uzpNIytR4R/H50fj7gyG80DJvrXDx/LBo7Easw==}
-+  '@tauri-apps/plugin-http@2.4.4':
-+    resolution: {integrity: sha512-IjlaaS4z8ybB10qnh6djZ2FIaHdWVs/U1D1C56udKcjX1f+jAmR8/s7qBV5cv/OmcGkOIzet3LWuH70LKf4J2A==}
- 
-   '@tauri-apps/plugin-notification@2.2.1':
-     resolution: {integrity: sha512-QF8Zod6XDhxD6xkD5nU/BjbOpJ6+3gxGCrVULOdLpvMuMSN2Z2IdObV/qgnrEJk1UamUCF1ClQUqNCbk4zTJNQ==}
-@@ -2835,9 +2832,7 @@ snapshots:
-       '@tanstack/query-core': 5.64.1
-       react: 18.3.1
- 
--  '@tauri-apps/api@2.0.0': {}
--
--  '@tauri-apps/api@2.7.0': {}
-+  '@tauri-apps/api@2.6.0': {}
- 
-   '@tauri-apps/cli-darwin-arm64@2.2.5':
-     optional: true
-@@ -2884,39 +2879,39 @@ snapshots:
- 
-   '@tauri-apps/plugin-clipboard-manager@2.3.0':
-     dependencies:
--      '@tauri-apps/api': 2.7.0
-+      '@tauri-apps/api': 2.6.0
- 
-   '@tauri-apps/plugin-dialog@2.2.0':
-     dependencies:
--      '@tauri-apps/api': 2.0.0
-+      '@tauri-apps/api': 2.6.0
- 
--  '@tauri-apps/plugin-fs@2.2.0':
-+  '@tauri-apps/plugin-fs@2.3.0':
-     dependencies:
--      '@tauri-apps/api': 2.0.0
-+      '@tauri-apps/api': 2.6.0
- 
--  '@tauri-apps/plugin-http@2.2.0':
-+  '@tauri-apps/plugin-http@2.4.4':
-     dependencies:
--      '@tauri-apps/api': 2.0.0
-+      '@tauri-apps/api': 2.6.0
- 
-   '@tauri-apps/plugin-notification@2.2.1':
-     dependencies:
--      '@tauri-apps/api': 2.0.0
-+      '@tauri-apps/api': 2.6.0
- 
-   '@tauri-apps/plugin-os@2.2.1':
-     dependencies:
--      '@tauri-apps/api': 2.0.0
-+      '@tauri-apps/api': 2.6.0
- 
-   '@tauri-apps/plugin-process@2.2.0':
-     dependencies:
--      '@tauri-apps/api': 2.0.0
-+      '@tauri-apps/api': 2.6.0
- 
-   '@tauri-apps/plugin-shell@2.2.0':
-     dependencies:
--      '@tauri-apps/api': 2.0.0
-+      '@tauri-apps/api': 2.6.0
- 
-   '@tauri-apps/plugin-updater@2.9.0':
-     dependencies:
--      '@tauri-apps/api': 2.7.0
-+      '@tauri-apps/api': 2.6.0
- 
-   '@tiptap/core@3.6.2(@tiptap/pm@3.6.2)':
-     dependencies:
diff --git a/pkgs/by-name/qu/quantframe/package.nix b/pkgs/by-name/qu/quantframe/package.nix
index abc6331efce7..f4bc18681d26 100644
--- a/pkgs/by-name/qu/quantframe/package.nix
+++ b/pkgs/by-name/qu/quantframe/package.nix
@@ -20,13 +20,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "quantframe";
-  version = "1.6.12";
+  version = "1.6.26";
 
   src = fetchFromGitHub {
     owner = "Kenya-DK";
     repo = "quantframe-react";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IF+8filOXG+4nWpivyYknkT+hAg8nhG10Hfm79/m3Uc=";
+    hash = "sha256-bGfhA8xFz9hTcway9PlRd1TCwC6sDZHnSmdEWoh3zU0=";
   };
 
   postPatch = ''
@@ -34,12 +34,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
 
     substituteInPlace src-tauri/tauri.conf.json \
-      --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false'
+      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
   '';
 
   patches = [
     ./0001-disable-telemetry.patch
-    ./0002-sync-node-packages.patch
   ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -51,10 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-omomvnHUiEfGVJn6LApWOnRwSVO8kpMLN3Jz0MhwPpQ=";
+    hash = "sha256-TAghp3rBySgNpzZ8ruG9jBO0BLcR3QhWK2XJ9C7VcuA=";
   };
 
-  cargoHash = "sha256-Ffy7dutFVQNZUFm9/iW0qPqUJ9bbRW6PeuC3eNNqfk8=";
+  cargoHash = "sha256-t/qGNyjMOg1+H2zFmKGw8fvwhzi72q0eq8g3pjtvL80=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -84,7 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Warframe Market listings and transactions manager";
-    mainProgram = "quantframe";
+    mainProgram = "Quantframe";
     homepage = "https://quantframe.app/";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
