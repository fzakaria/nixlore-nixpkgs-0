From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] misskey: 2025.6.3 -> 2025.7.0
Date: Tue, 22 Jul 2025 03:16:19 +0000
Message-ID: <427308.patch.c9e7ea0cee7f@nixpkgs.nixlore.dev>
In-Reply-To: <427308@nixpkgs.nixlore.dev>
References: <427308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427308/commits/c9e7ea0cee7f278a27c6deece8d3e11cfc13c488
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/misskey/package.nix          |  19 +-
 pkgs/by-name/mi/misskey/pnpm-lock.yaml.patch | 270 +++++++++++++++++++
 2 files changed, 284 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/mi/misskey/pnpm-lock.yaml.patch

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index e840b4491f51..8f96f1353067 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -17,16 +17,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "misskey";
-  version = "2025.6.3";
+  version = "2025.7.0";
 
   src = fetchFromGitHub {
     owner = "misskey-dev";
     repo = "misskey";
     tag = finalAttrs.version;
-    hash = "sha256-6UZcIZlfcYcQgjR/jrNhsoLNQGml2tjK3LYLI0fdgMU=";
+    hash = "sha256-LtBggq60buNPnGPSbh+TcFODxCoqX+rFdX0P7dYMYI0=";
     fetchSubmodules = true;
   };
 
+  patches = [
+    ./pnpm-lock.yaml.patch
+  ];
+
   nativeBuildInputs = [
     nodejs
     pnpm_9.configHook
@@ -36,9 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   # https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm
   pnpmDeps = pnpm_9.fetchDeps {
-    inherit (finalAttrs) pname version src;
-    fetcherVersion = 1;
-    hash = "sha256-T8LwpEjeWNmkIo3Dn1BCFHBsTzA/Dt6/pk/NMtvT0N4=";
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      patches
+      ;
+    fetcherVersion = 2;
+    hash = "sha256-5yuM56sLDSo4M5PDl3gUZOdSexW1YjfYBR3BJMqNHzU=";
   };
 
   buildPhase = ''
diff --git a/pkgs/by-name/mi/misskey/pnpm-lock.yaml.patch b/pkgs/by-name/mi/misskey/pnpm-lock.yaml.patch
new file mode 100644
index 000000000000..a3db65c7e052
--- /dev/null
+++ b/pkgs/by-name/mi/misskey/pnpm-lock.yaml.patch
@@ -0,0 +1,270 @@
+--- a/pnpm-lock.yaml
++++ b/pnpm-lock.yaml
+@@ -11,7 +11,7 @@
+ 
+ patchedDependencies:
+   typeorm:
+-    hash: 2677b97a423e157945c154e64183d3ae2eb44dfa9cb0e5ce731a7612f507bb56
++    hash: i7ls76affxbomopkwkccq5jvsu
+     path: patches/typeorm.patch
+ 
+ importers:
+@@ -51,6 +51,10 @@
+       typescript:
+         specifier: 5.8.3
+         version: 5.8.3
++    optionalDependencies:
++      '@tensorflow/tfjs-core':
++        specifier: 4.22.0
++        version: 4.22.0(encoding@0.1.13)
+     devDependencies:
+       '@misskey-dev/eslint-plugin':
+         specifier: 2.1.0
+@@ -85,10 +89,6 @@
+       start-server-and-test:
+         specifier: 2.0.12
+         version: 2.0.12
+-    optionalDependencies:
+-      '@tensorflow/tfjs-core':
+-        specifier: 4.22.0
+-        version: 4.22.0(encoding@0.1.13)
+ 
+   packages/backend:
+     dependencies:
+@@ -427,7 +427,7 @@
+         version: 4.2.0
+       typeorm:
+         specifier: 0.3.24
+-        version: 0.3.24(patch_hash=2677b97a423e157945c154e64183d3ae2eb44dfa9cb0e5ce731a7612f507bb56)(ioredis@5.6.1)(pg@8.16.0)(reflect-metadata@0.2.2)
++        version: 0.3.24(patch_hash=i7ls76affxbomopkwkccq5jvsu)(ioredis@5.6.1)(pg@8.16.0)(reflect-metadata@0.2.2)
+       typescript:
+         specifier: 5.8.3
+         version: 5.8.3
+@@ -446,6 +446,94 @@
+       xev:
+         specifier: 3.0.2
+         version: 3.0.2
++    optionalDependencies:
++      '@swc/core-android-arm64':
++        specifier: 1.3.11
++        version: 1.3.11
++      '@swc/core-darwin-arm64':
++        specifier: 1.12.0
++        version: 1.12.0
++      '@swc/core-darwin-x64':
++        specifier: 1.12.0
++        version: 1.12.0
++      '@swc/core-freebsd-x64':
++        specifier: 1.3.11
++        version: 1.3.11
++      '@swc/core-linux-arm-gnueabihf':
++        specifier: 1.12.0
++        version: 1.12.0
++      '@swc/core-linux-arm64-gnu':
++        specifier: 1.12.0
++        version: 1.12.0
++      '@swc/core-linux-arm64-musl':
++        specifier: 1.12.0
++        version: 1.12.0
++      '@swc/core-linux-x64-gnu':
++        specifier: 1.12.0
++        version: 1.12.0
++      '@swc/core-linux-x64-musl':
++        specifier: 1.12.0
++        version: 1.12.0
++      '@swc/core-win32-arm64-msvc':
++        specifier: 1.12.0
++        version: 1.12.0
++      '@swc/core-win32-ia32-msvc':
++        specifier: 1.12.0
++        version: 1.12.0
++      '@swc/core-win32-x64-msvc':
++        specifier: 1.12.0
++        version: 1.12.0
++      '@tensorflow/tfjs':
++        specifier: 4.22.0
++        version: 4.22.0(encoding@0.1.13)(seedrandom@3.0.5)
++      '@tensorflow/tfjs-node':
++        specifier: 4.22.0
++        version: 4.22.0(encoding@0.1.13)(seedrandom@3.0.5)
++      bufferutil:
++        specifier: 4.0.9
++        version: 4.0.9
++      slacc-android-arm-eabi:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-android-arm64:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-darwin-arm64:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-darwin-universal:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-darwin-x64:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-freebsd-x64:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-linux-arm-gnueabihf:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-linux-arm64-gnu:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-linux-arm64-musl:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-linux-x64-gnu:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-linux-x64-musl:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-win32-arm64-msvc:
++        specifier: 0.0.10
++        version: 0.0.10
++      slacc-win32-x64-msvc:
++        specifier: 0.0.10
++        version: 0.0.10
++      utf-8-validate:
++        specifier: 6.0.5
++        version: 6.0.5
+     devDependencies:
+       '@jest/globals':
+         specifier: 29.7.0
+@@ -612,94 +700,6 @@
+       supertest:
+         specifier: 7.1.1
+         version: 7.1.1
+-    optionalDependencies:
+-      '@swc/core-android-arm64':
+-        specifier: 1.3.11
+-        version: 1.3.11
+-      '@swc/core-darwin-arm64':
+-        specifier: 1.12.0
+-        version: 1.12.0
+-      '@swc/core-darwin-x64':
+-        specifier: 1.12.0
+-        version: 1.12.0
+-      '@swc/core-freebsd-x64':
+-        specifier: 1.3.11
+-        version: 1.3.11
+-      '@swc/core-linux-arm-gnueabihf':
+-        specifier: 1.12.0
+-        version: 1.12.0
+-      '@swc/core-linux-arm64-gnu':
+-        specifier: 1.12.0
+-        version: 1.12.0
+-      '@swc/core-linux-arm64-musl':
+-        specifier: 1.12.0
+-        version: 1.12.0
+-      '@swc/core-linux-x64-gnu':
+-        specifier: 1.12.0
+-        version: 1.12.0
+-      '@swc/core-linux-x64-musl':
+-        specifier: 1.12.0
+-        version: 1.12.0
+-      '@swc/core-win32-arm64-msvc':
+-        specifier: 1.12.0
+-        version: 1.12.0
+-      '@swc/core-win32-ia32-msvc':
+-        specifier: 1.12.0
+-        version: 1.12.0
+-      '@swc/core-win32-x64-msvc':
+-        specifier: 1.12.0
+-        version: 1.12.0
+-      '@tensorflow/tfjs':
+-        specifier: 4.22.0
+-        version: 4.22.0(encoding@0.1.13)(seedrandom@3.0.5)
+-      '@tensorflow/tfjs-node':
+-        specifier: 4.22.0
+-        version: 4.22.0(encoding@0.1.13)(seedrandom@3.0.5)
+-      bufferutil:
+-        specifier: 4.0.9
+-        version: 4.0.9
+-      slacc-android-arm-eabi:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-android-arm64:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-darwin-arm64:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-darwin-universal:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-darwin-x64:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-freebsd-x64:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-linux-arm-gnueabihf:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-linux-arm64-gnu:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-linux-arm64-musl:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-linux-x64-gnu:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-linux-x64-musl:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-win32-arm64-msvc:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      slacc-win32-x64-msvc:
+-        specifier: 0.0.10
+-        version: 0.0.10
+-      utf-8-validate:
+-        specifier: 6.0.5
+-        version: 6.0.5
+ 
+   packages/frontend:
+     dependencies:
+@@ -11221,8 +11221,8 @@
+   vue-component-type-helpers@2.2.12:
+     resolution: {integrity: sha512-YbGqHZ5/eW4SnkPNR44mKVc6ZKQoRs/Rux1sxC6rdwXb4qpbOSYfDr9DsTHolOTGmIKgM9j141mZbBeg05R1pw==}
+ 
+-  vue-component-type-helpers@3.0.1:
+-    resolution: {integrity: sha512-j23mCB5iEbGsyIhnVdXdWUOg+UdwmVxpKnYYf2j+4ppCt5VSFXKjwu9YFt0QYxUaf5G99PuHsVfRScjHCRSsGQ==}
++  vue-component-type-helpers@3.0.3:
++    resolution: {integrity: sha512-koiBu7lO8e6w/UlbZAAIW11qcFQocYIl7Nh/SVwGZ804ej5KrncU32bRxi2zfU2Kyf6HWuk1CeeVP2rhIL+vyQ==}
+ 
+   vue-demi@0.14.7:
+     resolution: {integrity: sha512-EOG8KXDQNwkJILkx/gPcoL/7vH+hORoBaKgGe+6W7VFMvCYJfmF2dGbvgDroVnI8LU7/kTu8mbjRZGBU1z9NTA==}
+@@ -14955,7 +14955,7 @@
+       ts-dedent: 2.2.0
+       type-fest: 2.19.0
+       vue: 3.5.17(typescript@5.8.3)
+-      vue-component-type-helpers: 3.0.1
++      vue-component-type-helpers: 3.0.3
+ 
+   '@stylistic/eslint-plugin@2.13.0(eslint@9.31.0)(typescript@5.8.3)':
+     dependencies:
+@@ -23034,7 +23034,7 @@
+ 
+   typedarray@0.0.6: {}
+ 
+-  typeorm@0.3.24(patch_hash=2677b97a423e157945c154e64183d3ae2eb44dfa9cb0e5ce731a7612f507bb56)(ioredis@5.6.1)(pg@8.16.0)(reflect-metadata@0.2.2):
++  typeorm@0.3.24(patch_hash=i7ls76affxbomopkwkccq5jvsu)(ioredis@5.6.1)(pg@8.16.0)(reflect-metadata@0.2.2):
+     dependencies:
+       '@sqltools/formatter': 1.2.5
+       ansis: 3.17.0
+@@ -23371,7 +23371,7 @@
+ 
+   vue-component-type-helpers@2.2.12: {}
+ 
+-  vue-component-type-helpers@3.0.1: {}
++  vue-component-type-helpers@3.0.3: {}
+ 
+   vue-demi@0.14.7(vue@3.5.17(typescript@5.8.3)):
+     dependencies:
