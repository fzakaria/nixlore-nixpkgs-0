From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xtoolBuildHook: init
Date: Sun, 02 Aug 2026 19:15:48 +0000
Message-ID: <548520.patch.3f59d3e721f7@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520/commits/3f59d3e721f7010c1070c83eae2f1d9b13f6b825
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 doc/hooks/xtool-build-hook.section.md      | 67 ++++++++++++++++++++++
 doc/nav.json                               |  4 ++
 doc/redirects.json                         | 24 ++++++++
 doc/release-notes/rl-2611.section.md       |  2 +
 pkgs/by-name/xt/xtool/package.nix          | 38 ++++++++++++
 pkgs/by-name/xt/xtoolBuildHook/clang.sh    | 12 ++++
 pkgs/by-name/xt/xtoolBuildHook/hook.sh     | 51 ++++++++++++++++
 pkgs/by-name/xt/xtoolBuildHook/package.nix | 45 +++++++++++++++
 8 files changed, 243 insertions(+)
 create mode 100644 doc/hooks/xtool-build-hook.section.md
 create mode 100755 pkgs/by-name/xt/xtoolBuildHook/clang.sh
 create mode 100644 pkgs/by-name/xt/xtoolBuildHook/hook.sh
 create mode 100644 pkgs/by-name/xt/xtoolBuildHook/package.nix

diff --git a/doc/hooks/xtool-build-hook.section.md b/doc/hooks/xtool-build-hook.section.md
new file mode 100644
index 000000000000..c92930037f21
--- /dev/null
+++ b/doc/hooks/xtool-build-hook.section.md
@@ -0,0 +1,67 @@
+# `xtoolBuildHook` {#xtool-build-hook}
+
+Build iOS apps from SwiftPM packages with [xtool](https://xtool.sh).
+It links the Darwin SDK from `xtool.sdk` into the build environment, runs {command}`xtool dev build`, and copies the resulting `.app` (or `.ipa`) into `$out`.
+
+The hook only works on Linux.
+The SDK needs Xcode, which must be added to the Nix store manually.
+
+The hook provides Swift, so only `swiftpm` needs to be added.
+List `xtoolBuildHook` before `swiftpm` in `nativeBuildInputs`, since the SwiftPM hook would otherwise set the build and install phases.
+
+## Example {#xtool-build-hook-example}
+
+:::{.example #xtool-build-hook-example-snippet}
+
+# Building an iOS app with `xtoolBuildHook`
+
+```nix
+{
+  stdenv,
+  fetchFromGitHub,
+  fetchSwiftPMDeps,
+  swiftpm,
+  xtoolBuildHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "some-ios-app";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "JohnSwift";
+    repo = "SomeApp";
+    tag = finalAttrs.version;
+    hash = "...";
+  };
+
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "...";
+  };
+
+  nativeBuildInputs = [
+    xtoolBuildHook
+    swiftpm
+  ];
+})
+```
+:::
+
+## Variables controlling `xtoolBuildHook` {#xtool-build-hook-variables}
+
+### `xtoolBuildFlags` {#xtool-build-hook-flags}
+
+Extra arguments to {command}`xtool dev build`, such as `--triple arm64-apple-ios-simulator` or `--ipa`.
+
+### `xtoolBuildConfig` {#xtool-build-hook-config}
+
+The build configuration, `release` by default.
+
+### `dontUseXtoolBuild` {#xtool-build-hook-dont-build}
+
+Don't use the hook's build phase.
+
+### `dontUseXtoolInstall` {#xtool-build-hook-dont-install}
+
+Don't use the hook's install phase.
diff --git a/doc/nav.json b/doc/nav.json
index fcd077f8abf5..c3009b5681fe 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -632,6 +632,10 @@
                 {
                   "id": "xfce4-dev-tools",
                   "file": "hooks/xfce4-dev-tools.section.md"
+                },
+                {
+                  "id": "xtool-build-hook",
+                  "file": "hooks/xtool-build-hook.section.md"
                 }
               ]
             }
diff --git a/doc/redirects.json b/doc/redirects.json
index 32c14fced5e0..4ac2679ccd10 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1179,6 +1179,30 @@
   "x86_64-darwin-26.11": [
     "release-notes.html#x86_64-darwin-26.11"
   ],
+  "xtool-build-hook": [
+    "index.html#xtool-build-hook"
+  ],
+  "xtool-build-hook-config": [
+    "index.html#xtool-build-hook-config"
+  ],
+  "xtool-build-hook-dont-build": [
+    "index.html#xtool-build-hook-dont-build"
+  ],
+  "xtool-build-hook-dont-install": [
+    "index.html#xtool-build-hook-dont-install"
+  ],
+  "xtool-build-hook-example": [
+    "index.html#xtool-build-hook-example"
+  ],
+  "xtool-build-hook-example-snippet": [
+    "index.html#xtool-build-hook-example-snippet"
+  ],
+  "xtool-build-hook-flags": [
+    "index.html#xtool-build-hook-flags"
+  ],
+  "xtool-build-hook-variables": [
+    "index.html#xtool-build-hook-variables"
+  ],
   "zip-files": [
     "index.html#zip-files"
   ],
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0fcee2392c7d..b364c369644f 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -512,6 +512,8 @@
   SingularityCE 4.6.0 was the last release.
   Use Apptainer (`apptainer`) instead.
 
+- [`xtoolBuildHook`](#xtool-build-hook) has been added for building iOS apps from SwiftPM packages with [xtool](https://xtool.sh).
+
 - Swift has been upgraded to Swift 6.4.0 from Swift 5.10.1.
   The Swift packaging has been rewritten.
 
diff --git a/pkgs/by-name/xt/xtool/package.nix b/pkgs/by-name/xt/xtool/package.nix
index a6a27c185d88..002fd7923b77 100644
--- a/pkgs/by-name/xt/xtool/package.nix
+++ b/pkgs/by-name/xt/xtool/package.nix
@@ -21,6 +21,7 @@
   unzip,
   versionCheckHook,
   xz,
+  xtoolBuildHook,
   zip,
   zlib,
 }:
@@ -117,6 +118,43 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     sdk = callPackage ./sdk.nix { xtool = finalAttrs.finalPackage; };
+
+    tests =
+      let
+        # builds one of upstream's examples the way their Examples/test.sh does
+        buildExample =
+          name: dir: extraAttrs:
+          stdenv.mkDerivation (
+            {
+              name = "xtool-${name}";
+              inherit (finalAttrs) src;
+              sourceRoot = "${finalAttrs.src.name}/Examples/${dir}";
+
+              nativeBuildInputs = [
+                (xtoolBuildHook.override { xtool = finalAttrs.finalPackage; })
+                swiftpm
+              ];
+
+              xtoolBuildFlags = [
+                "--triple"
+                "arm64-apple-ios-simulator"
+              ];
+            }
+            // extraAttrs
+          );
+      in
+      {
+        demo-simple = buildExample "demo-simple" "DemoSimple" { };
+
+        demo-tca = buildExample "demo-tca" "DemoTCA" {
+          swiftpmDeps = fetchSwiftPMDeps {
+            name = "xtool-demo-tca";
+            inherit (finalAttrs) src;
+            sourceRoot = "${finalAttrs.src.name}/Examples/DemoTCA";
+            hash = "sha256-q86v9UoEqD5afZN9tS/zfgjheS1t0/p5GhZradwcKMk=";
+          };
+        };
+      };
   };
 
   meta = {
diff --git a/pkgs/by-name/xt/xtoolBuildHook/clang.sh b/pkgs/by-name/xt/xtoolBuildHook/clang.sh
new file mode 100755
index 000000000000..3d271270c499
--- /dev/null
+++ b/pkgs/by-name/xt/xtoolBuildHook/clang.sh
@@ -0,0 +1,12 @@
+#!@shell@
+# Apple targets use the unwrapped clang, everything else the wrapped one.
+prev=
+for arg in "$@"; do
+  case "$prev/$arg" in
+    -target/*-apple-* | -triple/*-apple-* | */--target=*-apple-*)
+      exec "@apple@" "$@"
+      ;;
+  esac
+  prev=$arg
+done
+exec "@host@" "$@"
diff --git a/pkgs/by-name/xt/xtoolBuildHook/hook.sh b/pkgs/by-name/xt/xtoolBuildHook/hook.sh
new file mode 100644
index 000000000000..76259756d528
--- /dev/null
+++ b/pkgs/by-name/xt/xtoolBuildHook/hook.sh
@@ -0,0 +1,51 @@
+# shellcheck shell=bash
+
+# xtool looks for the SDK in SwiftPM's config directory
+xtoolSetupSdk() {
+    export XDG_CONFIG_HOME="$NIX_BUILD_TOP/.config"
+    mkdir -p "$XDG_CONFIG_HOME/swiftpm/swift-sdks"
+    ln -s @sdk@ "$XDG_CONFIG_HOME/swiftpm/swift-sdks/darwin.artifactbundle"
+}
+
+postHooks+=(xtoolSetupSdk)
+
+xtoolBuildPhase() {
+    runHook preBuild
+
+    local flagsArray=(
+        --configuration "${xtoolBuildConfig-release}"
+    )
+    concatTo flagsArray xtoolBuildFlags xtoolBuildFlagsArray
+
+    echoCmd 'xtool build flags' "${flagsArray[@]}"
+    xtool dev build "${flagsArray[@]}"
+
+    runHook postBuild
+}
+
+if [ -z "${dontUseXtoolBuild-}" ] && [ -z "${buildPhase-}" ]; then
+    buildPhase=xtoolBuildPhase
+fi
+
+xtoolInstallPhase() {
+    runHook preInstall
+
+    local bundle bundles=()
+    for bundle in xtool/*.app xtool/*.ipa; do
+        [ -e "$bundle" ] && bundles+=("$bundle")
+    done
+    if [ ${#bundles[@]} -eq 0 ]; then
+        echo "xtoolInstallPhase: no .app or .ipa in xtool/" >&2
+        exit 1
+    fi
+
+    # shellcheck disable=SC2154
+    mkdir -p "$out"
+    cp -R "${bundles[@]}" "$out/"
+
+    runHook postInstall
+}
+
+if [ -z "${dontUseXtoolInstall-}" ] && [ -z "${installPhase-}" ]; then
+    installPhase=xtoolInstallPhase
+fi
diff --git a/pkgs/by-name/xt/xtoolBuildHook/package.nix b/pkgs/by-name/xt/xtoolBuildHook/package.nix
new file mode 100644
index 000000000000..6a71ad11b9dd
--- /dev/null
+++ b/pkgs/by-name/xt/xtoolBuildHook/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  makeSetupHook,
+  runCommand,
+  runtimeShell,
+  swift,
+  xtool,
+}:
+
+let
+  # TODO: drop once Swift's bin/clang can build for Apple targets
+  # cc-wrapper adds Linux link flags, and the fork's libclang emits flags upstream clang rejects
+  swift' = swift.override (prev: {
+    llvmPackages_upstream = prev.llvmPackages_upstream // {
+      clang = runCommand "xtool-clang" { } ''
+        mkdir -p $out/bin
+        # Swift reads the libc flags from here
+        ln -s ${prev.llvmPackages_upstream.clang}/nix-support $out/nix-support
+        for c in clang clang++; do
+          substitute ${./clang.sh} $out/bin/$c \
+            --subst-var-by shell ${runtimeShell} \
+            --subst-var-by apple ${prev.llvmPackages.clang-unwrapped}/bin/$c \
+            --subst-var-by host ${prev.llvmPackages_upstream.clang}/bin/$c
+          chmod +x $out/bin/$c
+        done
+      '';
+    };
+  });
+in
+makeSetupHook {
+  name = "xtool-build-hook";
+  propagatedBuildInputs = [
+    xtool
+    swift'
+  ];
+  substitutions.sdk = xtool.sdk;
+  passthru.tests = xtool.tests;
+  meta = {
+    description = "Setup hook for building iOS apps with xtool";
+    inherit (xtool.meta) maintainers;
+    inherit (xtool.sdk.meta) platforms;
+    hydraPlatforms = [ ];
+    license = lib.licenses.mit;
+  };
+} ./hook.sh
