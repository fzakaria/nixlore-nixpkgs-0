From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] swiftPackages_ng.swiftpmUnpackHook: init at 6.2.4
Date: Sun, 30 Aug 2026 03:43:06 +0000
Message-ID: <557896.patch.deff8c14929d@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/deff8c14929d2fd48f3c18297195e660fc792125
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sets up the Swift package with its dependencies “vendored” from the FOD
created by `fetchSwiftPMDeps`. Because SwiftPM does not support
vendoring dependencies natively, this hook instead sets them up as if
they are being “edited”, which causes SwiftPM to use what has been
copied or symlinked into the top-level `Packages` folder of the build.
---
 .../by-name/sw/swiftpmUnpackHook/package.nix  | 13 ++++++
 .../sw/swiftpmUnpackHook/setup-hook.sh        | 46 +++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftpmUnpackHook/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftpmUnpackHook/setup-hook.sh

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmUnpackHook/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmUnpackHook/package.nix
new file mode 100644
index 000000000000..e3c19f343b7e
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmUnpackHook/package.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  jq,
+  makeSetupHook,
+  swiftpm,
+}:
+
+makeSetupHook {
+  name = "${lib.getName swiftpm}-unpack-hook-${lib.getVersion swiftpm}";
+  substitutions = {
+    jq = lib.getExe jq;
+  };
+} ./setup-hook.sh
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmUnpackHook/setup-hook.sh b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmUnpackHook/setup-hook.sh
new file mode 100644
index 000000000000..c991654efa92
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmUnpackHook/setup-hook.sh
@@ -0,0 +1,46 @@
+# shellcheck shell=bash
+
+swiftpmUnpackDeps() {
+    if [ -n "$swiftpmDeps" ]; then
+       echo "Unpacking SwiftPM dependencies"
+
+       # Set up `workspace-state.json`. Local packages must be added now, or SwiftPM will try to fetch their dependencies.
+       mkdir -p "$NIX_BUILD_TOP/$sourceRoot/.build"
+       @jq@ -s --sort-keys '
+           {
+               "object": {
+                   "artifacts": [ ],
+                   "dependencies": (
+                       (.[0] | .object.dependencies)
+                       + [ .[1] | .dependencies[] | select(.fileSystem) | .[][] |
+                           {
+                               "basedOn": null,
+                               "packageRef": {
+                                 "identity": .identity,
+                                 "kind": "fileSystem",
+                                 "location": .path,
+                                 "name": .path | sub("\\.git$"; "") | split("/")[-1]
+                               },
+                               "state": {
+                                 "name": "fileSystem",
+                                 "path": .path
+                               },
+                               "subpath": .identity
+                           }
+                       ]
+                   ),
+               "prebuilts": [ ],
+           },
+           "version": 7
+         }
+       ' "$swiftpmDeps/workspace-state.json" <(swift package dump-package --package-path "$NIX_BUILD_TOP/$sourceRoot") \
+         > "$NIX_BUILD_TOP/$sourceRoot/.build/workspace-state.json~"
+       mv "$NIX_BUILD_TOP/$sourceRoot/.build/workspace-state.json~" "$NIX_BUILD_TOP/$sourceRoot/.build/workspace-state.json"
+
+       # The closest thing to vendoring SwiftPM supports is setting up a dependencies as edited at `Packages`.
+       ln -s "$swiftpmDeps/Packages" "$NIX_BUILD_TOP/$sourceRoot/Packages"
+    fi
+}
+
+appendToVar postUnpackHooks swiftpmUnpackDeps
+
