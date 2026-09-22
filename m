From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] swiftPackages.prefetch-swiftpm-deps: init
Date: Tue, 22 Sep 2026 02:26:08 +0000
Message-ID: <565702.patch.021268748fbb@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/021268748fbbb01d6715cdfc35e48b83409d92ef
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is based on the logic used by `fetchSwiftPMDeps`. Its interface and
intended use is similar to `prefetch-npm-deps`.
---
 doc/languages-frameworks/swift.section.md     | 20 +++++-
 doc/redirects.json                            |  3 +
 .../pr/prefetch-swiftpm-deps/package.nix      | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 86 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix

diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index eb826246613f..d1e0d8496ee6 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -78,7 +78,7 @@ Otherwise, set `swiftpmDeps` as follows:
 ```
 
 The `src` attribute is required as is the `hash`.
-The first time you build your  package, you will need to set `hash` to an empty value by using `lib.fakeHash` to get the hash for your dependencies.
+The hash in most cases can be calculated using [`prefetch-swiftpm-deps`](#ssec-swiftpm-prefetch-dependencies).
 The following optional attributes can also be used:
 
 - `name`: Sets the name of the vendored dependencies fixed-output derivation.
@@ -165,6 +165,24 @@ stdenv.mkDerivation (finalAttrs: {
 })
 ```
 
+#### prefetch-swiftpm-deps {#ssec-swiftpm-prefetch-dependencies}
+
+`prefetch-swiftpm-deps` is a package in Nixpkgs that calculates the hash required by `fetchSwiftPMDeps`.
+It is intended for use in update scripts.
+If you perform non-trivial manipulations of or apply patches to `Package.resolved` in `fetchSwiftPMDeps`, you must perform the same manipulations in your update script before passing it to `prefetch-swiftpm-deps`.
+
+```console
+$ ls
+Package.resolved  Package.swift  Sources
+$ prefetch-swiftpm-deps Package.resolved
+...
+sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
+```
+
+Note: `prefetch-swiftpm-deps` takes an optional third argument for where to save the dependencies.
+This is used in the implementation of `fetchSwiftPMDeps` and is not intended for general use.
+You can (and should) omit it in your update scripts.
+
 #### Patching dependencies {#ssec-swiftpm-patching-dependencies}
 
 In some cases, it may be necessary to patch a SwiftPM dependency.
diff --git a/doc/redirects.json b/doc/redirects.json
index 5f3f797e7c3a..035f28d2efe4 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -4597,6 +4597,9 @@
   "ssec-swift-packaging-with-swiftpm2nix": [
     "index.html#ssec-swift-packaging-with-swiftpm2nix"
   ],
+  "ssec-swiftpm-prefetch-dependencies": [
+    "index.html#ssec-swiftpm-prefetch-dependencies"
+  ],
   "ssec-swiftpm-patching-dependencies": [
     "index.html#ssec-swiftpm-patching-dependencies"
   ],
diff --git a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix
new file mode 100644
index 000000000000..dde9aeed75b4
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  coreutils,
+  jq,
+  nix,
+  nix-prefetch-git,
+  writeShellScriptBin,
+}:
+
+writeShellScriptBin "prefetch-swiftpm-deps" ''
+  set -eu -o pipefail
+
+  resolved=''${1-}
+  dest=''${2-}
+
+  if [ -z "$resolved" ]; then
+      echo "usage: $0 <path/to/Package.resolved>" >&2
+      echo >&2
+      echo "Prefetches SwiftPM dependencies for use by fetchSwiftPMDeps." >&2
+      exit 1
+  fi
+  resolved=$(realpath "$resolved")
+
+  if [ -z "''${2-}" ]; then
+    dest=$(${lib.escapeShellArg (lib.getExe' coreutils "mktemp")} -d)
+    trap '${lib.escapeShellArg (lib.getExe' nix "nix-hash")} --sri --type sha256 "$dest"; rm -rf -- "$dest"' EXIT
+  fi
+  dest=$(realpath "$dest")
+
+  stagingResolved=$dest/Package.resolved
+
+  # Convert version 1 to version 2 because its pins `schema` differs.
+  # Version 3 has the same pins schema, so it is already compatible.
+  if [ "$(${lib.escapeShellArg (lib.getExe jq)} --raw-output '.version' < "$resolved")" = "1" ]; then
+    ${lib.escapeShellArg (lib.getExe jq)} '
+       {
+           pins: [
+               .object.pins[] | {
+                   identity: .package,
+                   kind: "remoteSourceControl",
+                   location: .repositoryURL,
+                   state: .state
+               }
+           ],
+           version: 2
+       }
+    ' < "$resolved" > "$stagingResolved"
+  else
+    cp "$resolved" "$stagingResolved"
+  fi
+
+  if [ -n "$(${lib.escapeShellArg (lib.getExe jq)} --raw-output '.pins[] | select(.kind != "remoteSourceControl")' < "$stagingResolved")" ]; then
+    echo "Only Git-based dependencies are supported by fetchSwiftPMDeps"
+    exit 1
+  fi
+
+  ${lib.escapeShellArg (lib.getExe jq)} --raw-output0 '.pins[] | select(.kind == "remoteSourceControl")' < "$stagingResolved" | while IFS= read -d "" pin; do
+    url=$(${lib.escapeShellArg (lib.getExe jq)} --raw-output '.location' <<< "$pin")
+    name=$(basename "$url" .git)
+    rev=$(${lib.escapeShellArg (lib.getExe jq)} --raw-output '.state.revision' <<< "$pin")
+    ${lib.escapeShellArg (lib.getExe nix-prefetch-git)} --builder --quiet --fetch-submodules --url "$url" --rev "$rev" --out "$dest/Packages/$name"
+  done
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ce5cbcb1678..0b9d4ef53a3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4068,6 +4068,7 @@ with pkgs;
   swiftPackages = recurseIntoAttrs (callPackage ./swift-packages.nix { });
   inherit (swiftPackages)
     fetchSwiftPMDeps
+    prefetch-swiftpm-deps
     sourcekit-lsp
     swift
     swift-corelibs-libdispatch
