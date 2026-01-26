From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heroic-unwrapped: bump to electron_39
Date: Mon, 26 Jan 2026 14:24:07 +0000
Message-ID: <484034.patch.576fc015bd67@nixpkgs.nixlore.dev>
In-Reply-To: <484034@nixpkgs.nixlore.dev>
References: <484034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484034/commits/576fc015bd6761bf7bc7f0a9771bc3ca63d7e529
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../he/heroic-unwrapped/bump-node-abi.patch   | 53 +++++++++++++++++++
 pkgs/by-name/he/heroic-unwrapped/package.nix  | 26 ++++++---
 2 files changed, 71 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/he/heroic-unwrapped/bump-node-abi.patch

diff --git a/pkgs/by-name/he/heroic-unwrapped/bump-node-abi.patch b/pkgs/by-name/he/heroic-unwrapped/bump-node-abi.patch
new file mode 100644
index 000000000000..3e38f02ddac1
--- /dev/null
+++ b/pkgs/by-name/he/heroic-unwrapped/bump-node-abi.patch
@@ -0,0 +1,53 @@
+diff --git a/package.json b/package.json
+index 80ff4d3..4c54077 100644
+--- a/package.json
++++ b/package.json
+@@ -159,6 +159,7 @@
+     "vite-plugin-svgr": "^4.3.0"
+   },
+   "resolutions": {
++    "node-abi": "3.87.0",
+     "ts-morph": "17.0.1"
+   }
+ }
+diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
+index a9e85b9..11d677c 100644
+--- a/pnpm-lock.yaml
++++ b/pnpm-lock.yaml
+@@ -6,6 +6,7 @@ settings:
+ 
+ overrides:
+   ts-morph: 17.0.1
++  node-abi: 3.87.0
+ 
+ patchedDependencies:
+   '@types/node@22.15.18':
+@@ -4469,8 +4471,8 @@ packages:
+   no-case@3.0.4:
+     resolution: {integrity: sha512-fgAN3jGAh+RoxUGZHTSOLJIqUc2wmoBwGR4tbpNAKmmovFoWq0OdRkb0VkldReO2a2iBT/OEulG9XSUc10r3zg==}
+ 
+-  node-abi@3.75.0:
+-    resolution: {integrity: sha512-OhYaY5sDsIka7H7AtijtI9jwGYLyl29eQn/W623DiN/MIv5sUqc4g7BIDThX+gb7di9f6xK02nkp8sdfFWZLTg==}
++  node-abi@3.87.0:
++    resolution: {integrity: sha512-+CGM1L1CgmtheLcBuleyYOn7NWPVu0s0EJH2C4puxgEZb9h8QpR9G2dBfZJOAUhi7VQxuBPMd0hiISWcTyiYyQ==}
+     engines: {node: '>=10'}
+ 
+   node-addon-api@1.7.2:
+@@ -6376,7 +6380,7 @@ snapshots:
+       detect-libc: 2.0.4
+       fs-extra: 10.1.0
+       got: 11.8.6
+-      node-abi: 3.75.0
++      node-abi: 3.87.0
+       node-api-version: 0.2.1
+       ora: 5.4.1
+       read-binary-file-arch: 1.0.6
+@@ -11110,7 +11114,7 @@ snapshots:
+       lower-case: 2.0.2
+       tslib: 2.8.1
+ 
+-  node-abi@3.75.0:
++  node-abi@3.87.0:
+     dependencies:
+       semver: 7.7.2
+ 
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 55471a34308f..16cbb909b86e 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -10,8 +10,9 @@
   nodejs,
   python3,
   makeWrapper,
-  # Electron updates frequently break Heroic, so pin same version as upstream, or newest non-EOL.
-  electron_37,
+  # Electron updates can break Heroic, so try to use same version as upstream.
+  # If the used electron version is higher than upstream's then the node-abi package might need to be updated
+  electron_39,
   vulkan-helper,
   gogdl,
   nile,
@@ -20,10 +21,12 @@
 }:
 
 let
+  pnpm = pnpm_10;
+  electron = electron_39;
+
   legendary = callPackage ./legendary.nix { };
   epic-integration = callPackage ./epic-integration.nix { };
   comet-gog = comet-gog_heroic;
-  electron = electron_37;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "heroic-unwrapped";
@@ -37,16 +40,21 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
-    fetcherVersion = 1;
-    hash = "sha256-F8H0eYltIJ0S8AX+2S3cR+v8dvePw09VWToVOLM8qII=";
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      patches
+      ;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-+NNX4Mq0LY2vFI6GOYccWSX4TI+tJR+WokT0dAjbgm4=";
   };
 
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_10
+    pnpm
     python3
     makeWrapper
   ];
@@ -56,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-non-steam-shortcuts.patch
     # Fixes incorrect path to GalaxyCommunication.exe
     ./pr-4885.patch
+    # Add support for compiling with electron_39 headers
+    ./bump-node-abi.patch
   ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
