From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mkProtonBinDerivation: init
Date: Thu, 29 Oct 2026 06:37:56 +0000
Message-ID: <580401.patch.9db00fa9e88c@nixpkgs.nixlore.dev>
In-Reply-To: <580401@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401/commits/9db00fa9e88c825ca6efdb6895d4e47db1876cac
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a build helper for prebuilt Proton releases used with programs.steam.extraCompatPackages. It moves the steamcompattool packaging out of proton-ge-bin so other Proton forks can share it.
---
 ci/OWNERS                                     |   1 +
 .../special/mkprotonbinderivation.section.md  | 107 ++++++++++++++++++
 doc/nav.json                                  |   4 +
 doc/redirects.json                            |  18 +++
 .../proton/mk-proton-bin-derivation.nix       |  80 +++++++++++++
 pkgs/build-support/proton/update-script.nix   |  45 ++++++++
 pkgs/top-level/all-packages.nix               |   3 +
 7 files changed, 258 insertions(+)
 create mode 100644 doc/build-helpers/special/mkprotonbinderivation.section.md
 create mode 100644 pkgs/build-support/proton/mk-proton-bin-derivation.nix
 create mode 100644 pkgs/build-support/proton/update-script.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 481f11a1b709..8d8162fad5a8 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -85,6 +85,7 @@
 
 # Nixpkgs build-support
 /pkgs/build-support/writers @lassulus
+/pkgs/build-support/proton @Mistyttm
 
 # Nix, the package manager
 # @raitobezarius is not "code owner", but is listed here to be notified of changes
diff --git a/doc/build-helpers/special/mkprotonbinderivation.section.md b/doc/build-helpers/special/mkprotonbinderivation.section.md
new file mode 100644
index 000000000000..dda42d335311
--- /dev/null
+++ b/doc/build-helpers/special/mkprotonbinderivation.section.md
@@ -0,0 +1,107 @@
+# pkgs.mkProtonBinDerivation {#sec-pkgs-mkProtonBinDerivation}
+
+`pkgs.mkProtonBinDerivation` packages a prebuilt release of Proton, or of another Steam compatibility tool, for use with the NixOS option [`programs.steam.extraCompatPackages`](https://search.nixos.org/options?show=programs.steam.extraCompatPackages).
+
+The tool is installed into the `steamcompattool` output, which is what `programs.steam.extraCompatPackages` adds to Steam.
+The release for the host system is symlinked into it, except for `compatibilitytool.vdf`, which is copied so the name of the tool can be replaced with `steamDisplayName`.
+
+`mkProtonBinDerivation` supports [fixed-point arguments](#chap-build-helpers-finalAttrs), and accepts all the attributes of `stdenvNoCC.mkDerivation`.
+
+## Inputs {#sec-pkgs-mkProtonBinDerivation-inputs}
+
+`variants` (Attribute set; _required_)
+
+: The release for each supported system, as an attribute set mapping a system to `{ src; toolName; }`:
+
+  - `src`: the unpacked release, usually from `fetchzip`.
+  - `toolName`: the name of the tool in the release's `compatibilitytool.vdf`.
+
+  `variants` is not passed on to the derivation, so changing the release for one system does not rebuild the others.
+  As a consequence it can't be changed with `overrideAttrs`; override `src` and `toolName` instead.
+
+  `meta.platforms` defaults to the systems listed in `variants`.
+
+`steamDisplayName` (String; _optional_)
+
+: The name shown in Steam.
+  Can be changed with `overrideAttrs`, which is useful to install several versions of a tool side by side.
+
+  _Default value:_ `pname`.
+
+## Update script {#sec-pkgs-mkProtonBinDerivation-update-script}
+
+`pkgs.proton-bin-update-script` creates a `passthru.updateScript` for packages built with `mkProtonBinDerivation`.
+It takes an attribute set with a single attribute:
+
+`latestVersionCommand` (String)
+
+: A shell snippet printing the latest upstream version.
+  `curl` and `jq` are available to it.
+
+The script updates `version` and the `src` of every system in `meta.platforms`, currently supporting `x86_64-linux` and `aarch64-linux`.
+Each system's release is fetched on the local machine. It exits without changes when the package is already at the latest version.
+
+The script reads the package to update from the environment set by `maintainers/scripts/update.nix`, so it has to be run through it:
+
+```shell
+nix-shell maintainers/scripts/update.nix --argstr package proton-ge-bin
+```
+
+## Examples {#sec-pkgs-mkProtonBinDerivation-examples}
+
+:::{.example #ex-pkgs-mkProtonBinDerivation}
+
+# Packaging a Proton release
+
+```nix
+{
+  lib,
+  mkProtonBinDerivation,
+  proton-bin-update-script,
+  fetchzip,
+}:
+
+mkProtonBinDerivation (finalAttrs: {
+  pname = "proton-example-bin";
+  version = "Proton-Example-1";
+  steamDisplayName = "Proton-Example";
+
+  variants = {
+    "x86_64-linux" = {
+      toolName = "${finalAttrs.version}-x86_64";
+      src = fetchzip {
+        url = "https://example.org/${finalAttrs.version}-x86_64.tar.gz";
+        hash = "...";
+      };
+    };
+  };
+
+  passthru.updateScript = proton-bin-update-script {
+    latestVersionCommand = ''
+      curl -fsSL https://example.org/releases.json | jq -er '.[0].tag_name'
+    '';
+  };
+
+  meta = {
+    description = "Example Proton fork";
+    license = lib.licenses.bsd3;
+  };
+})
+```
+
+:::
+
+:::{.example #ex-pkgs-mkProtonBinDerivation-steamDisplayName}
+
+# Changing the name shown in Steam
+
+```nix
+{ pkgs, ... }:
+{
+  programs.steam.extraCompatPackages = [
+    (pkgs.proton-ge-bin.overrideAttrs { steamDisplayName = "GE-Proton (Nix)"; })
+  ];
+}
+```
+
+:::
diff --git a/doc/nav.json b/doc/nav.json
index 92b3e8629753..48384016cfba 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -368,6 +368,10 @@
                 {
                   "id": "checkpoint-build",
                   "file": "build-helpers/special/checkpoint-build.section.md"
+                },
+                {
+                  "id": "mkprotonbinderivation",
+                  "file": "build-helpers/special/mkprotonbinderivation.section.md"
                 }
               ]
             },
diff --git a/doc/redirects.json b/doc/redirects.json
index 198b530e723a..ff6fd9806d81 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2513,6 +2513,24 @@
   "sec-checkpoint-build-example": [
     "index.html#sec-checkpoint-build-example"
   ],
+  "sec-pkgs-mkProtonBinDerivation": [
+    "index.html#sec-pkgs-mkProtonBinDerivation"
+  ],
+  "sec-pkgs-mkProtonBinDerivation-inputs": [
+    "index.html#sec-pkgs-mkProtonBinDerivation-inputs"
+  ],
+  "sec-pkgs-mkProtonBinDerivation-update-script": [
+    "index.html#sec-pkgs-mkProtonBinDerivation-update-script"
+  ],
+  "sec-pkgs-mkProtonBinDerivation-examples": [
+    "index.html#sec-pkgs-mkProtonBinDerivation-examples"
+  ],
+  "ex-pkgs-mkProtonBinDerivation": [
+    "index.html#ex-pkgs-mkProtonBinDerivation"
+  ],
+  "ex-pkgs-mkProtonBinDerivation-steamDisplayName": [
+    "index.html#ex-pkgs-mkProtonBinDerivation-steamDisplayName"
+  ],
   "sec-redisTestHook": [
     "index.html#sec-redisTestHook"
   ],
diff --git a/pkgs/build-support/proton/mk-proton-bin-derivation.nix b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
new file mode 100644
index 000000000000..4e1ee00d95cb
--- /dev/null
+++ b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenvNoCC,
+}:
+
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  excludeDrvArgNames = [ "variants" ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      variants,
+      meta ? { },
+      steamDisplayName ? finalAttrs.pname,
+      ...
+    }@args:
+    let
+      name = args.pname or "mkProtonBinDerivation";
+
+      # Ensure the structure of variants
+      checkVariant =
+        system:
+        let
+          variant = variants.${system};
+        in
+        lib.assertMsg (lib.elem system lib.platforms.all) "${name}: `${system}` in `variants` is not a known system"
+        && lib.assertMsg (
+          variant ? src && variant ? toolName
+        ) "${name}: `variants.${system}` must set `src` and `toolName`"
+        && lib.assertMsg (
+          removeAttrs variant [
+            "src"
+            "toolName"
+          ] == { }
+        ) "${name}: `variants.${system}` has unknown attributes, only `src` and `toolName` are allowed";
+    in
+    assert lib.all checkVariant (lib.attrNames variants);
+    {
+      inherit steamDisplayName;
+
+      inherit (variants.${stdenvNoCC.hostPlatform.system}) src toolName;
+
+      dontUnpack = true;
+      dontConfigure = true;
+      dontBuild = true;
+
+      outputs = [
+        "out"
+        "steamcompattool"
+      ];
+
+      installPhase = ''
+        runHook preInstall
+
+        # Make it impossible to add to an environment. You should use the appropriate NixOS option.
+        # Also leave some breadcrumbs in the file.
+        echo "${finalAttrs.pname} should not be installed into environments. Please use programs.steam.extraCompatPackages instead." > $out
+
+        mkdir $steamcompattool
+        ln -s $src/* $steamcompattool
+        rm $steamcompattool/compatibilitytool.vdf
+        cp $src/compatibilitytool.vdf $steamcompattool
+
+        runHook postInstall
+      '';
+
+      preFixup = ''
+        substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
+          --replace-fail "$toolName" "$steamDisplayName"
+      '';
+
+      meta = {
+        platforms = builtins.attrNames variants;
+        sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      }
+      // meta;
+    };
+}
diff --git a/pkgs/build-support/proton/update-script.nix b/pkgs/build-support/proton/update-script.nix
new file mode 100644
index 000000000000..0738f9e387f6
--- /dev/null
+++ b/pkgs/build-support/proton/update-script.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  writeShellScript,
+  curl,
+  jq,
+  common-updater-scripts,
+}:
+
+{ latestVersionCommand }:
+
+writeShellScript "proton-bin-update-script" ''
+  set -euo pipefail
+  export PATH=${
+    lib.makeBinPath [
+      curl
+      jq
+      common-updater-scripts
+    ]
+  }:$PATH
+
+  attr="''${UPDATE_NIX_ATTR_PATH:?run this through maintainers/scripts/update.nix}"
+  oldVersion="''${UPDATE_NIX_OLD_VERSION:?run this through maintainers/scripts/update.nix}"
+
+  version="$(${latestVersionCommand})"
+  if [[ -z "$version" || "$version" == null ]]; then
+    echo "$attr: could not determine the latest version" >&2
+    exit 1
+  fi
+  if [[ "$version" == "$oldVersion" ]]; then
+    echo "$attr: already at the latest version $version" >&2
+    exit 0
+  fi
+
+  for system in $(nix-instantiate --eval --json -A "$attr.meta.platforms" | jq -r '.[]'); do
+    case "$system" in
+      x86_64-linux) crossAttr=gnu64 ;;
+      aarch64-linux) crossAttr=aarch64-multiplatform ;;
+      *)
+        echo "$attr: don't know how to update the src for $system" >&2
+        exit 1
+        ;;
+    esac
+    update-source-version "pkgsCross.$crossAttr.$attr" "$version" --ignore-same-version
+  done
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da470c83fb26..6be5c620a3e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -748,6 +748,9 @@ with pkgs;
 
   mkBinaryCache = callPackage ../build-support/binary-cache { };
 
+  mkProtonBinDerivation = callPackage ../build-support/proton/mk-proton-bin-derivation.nix { };
+  proton-bin-update-script = callPackage ../build-support/proton/update-script.nix { };
+
   mkShell = callPackage ../build-support/mkshell { };
   mkShellNoCC = mkShell.override { stdenv = stdenvNoCC; };
 
