From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] prefetch-swiftpm-deps: move the script to a file
Date: Fri, 20 Nov 2026 17:01:11 +0000
Message-ID: <590919.patch.20ec7aea9609@nixpkgs.nixlore.dev>
In-Reply-To: <590919@nixpkgs.nixlore.dev>
References: <590919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590919/commits/20ec7aea960909492cdf02a3d59af1b7eb7523cd
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../pr/prefetch-swiftpm-deps/package.nix      | 67 +++----------------
 .../prefetch-swiftpm-deps.sh                  | 50 ++++++++++++++
 2 files changed, 61 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh

diff --git a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix
index dde9aeed75b4..fcace73c8413 100644
--- a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix
+++ b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix
@@ -1,63 +1,18 @@
 {
-  lib,
   coreutils,
   jq,
   nix,
   nix-prefetch-git,
-  writeShellScriptBin,
+  writeShellApplication,
 }:
 
-writeShellScriptBin "prefetch-swiftpm-deps" ''
-  set -eu -o pipefail
-
-  resolved=''${1-}
-  dest=''${2-}
-
-  if [ -z "$resolved" ]; then
-      echo "usage: $0 <path/to/Package.resolved>" >&2
-      echo >&2
-      echo "Prefetches SwiftPM dependencies for use by fetchSwiftPMDeps." >&2
-      exit 1
-  fi
-  resolved=$(realpath "$resolved")
-
-  if [ -z "''${2-}" ]; then
-    dest=$(${lib.escapeShellArg (lib.getExe' coreutils "mktemp")} -d)
-    trap '${lib.escapeShellArg (lib.getExe' nix "nix-hash")} --sri --type sha256 "$dest"; rm -rf -- "$dest"' EXIT
-  fi
-  dest=$(realpath "$dest")
-
-  stagingResolved=$dest/Package.resolved
-
-  # Convert version 1 to version 2 because its pins `schema` differs.
-  # Version 3 has the same pins schema, so it is already compatible.
-  if [ "$(${lib.escapeShellArg (lib.getExe jq)} --raw-output '.version' < "$resolved")" = "1" ]; then
-    ${lib.escapeShellArg (lib.getExe jq)} '
-       {
-           pins: [
-               .object.pins[] | {
-                   identity: .package,
-                   kind: "remoteSourceControl",
-                   location: .repositoryURL,
-                   state: .state
-               }
-           ],
-           version: 2
-       }
-    ' < "$resolved" > "$stagingResolved"
-  else
-    cp "$resolved" "$stagingResolved"
-  fi
-
-  if [ -n "$(${lib.escapeShellArg (lib.getExe jq)} --raw-output '.pins[] | select(.kind != "remoteSourceControl")' < "$stagingResolved")" ]; then
-    echo "Only Git-based dependencies are supported by fetchSwiftPMDeps"
-    exit 1
-  fi
-
-  ${lib.escapeShellArg (lib.getExe jq)} --raw-output0 '.pins[] | select(.kind == "remoteSourceControl")' < "$stagingResolved" | while IFS= read -d "" pin; do
-    url=$(${lib.escapeShellArg (lib.getExe jq)} --raw-output '.location' <<< "$pin")
-    name=$(basename "$url" .git)
-    rev=$(${lib.escapeShellArg (lib.getExe jq)} --raw-output '.state.revision' <<< "$pin")
-    ${lib.escapeShellArg (lib.getExe nix-prefetch-git)} --builder --quiet --fetch-submodules --url "$url" --rev "$rev" --out "$dest/Packages/$name"
-  done
-''
+writeShellApplication {
+  name = "prefetch-swiftpm-deps";
+  runtimeInputs = [
+    coreutils
+    jq
+    nix
+    nix-prefetch-git
+  ];
+  text = builtins.readFile ./prefetch-swiftpm-deps.sh;
+}
diff --git a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh
new file mode 100644
index 000000000000..9b5543707ba5
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh
@@ -0,0 +1,50 @@
+resolved=${1-}
+dest=${2-}
+
+if [ -z "$resolved" ]; then
+    echo "usage: $0 <path/to/Package.resolved>" >&2
+    echo >&2
+    echo "Prefetches SwiftPM dependencies for use by fetchSwiftPMDeps." >&2
+    exit 1
+fi
+resolved=$(realpath "$resolved")
+
+if [ -z "${2-}" ]; then
+  dest=$(mktemp -d)
+  trap 'nix-hash --sri --type sha256 "$dest"; rm -rf -- "$dest"' EXIT
+fi
+dest=$(realpath "$dest")
+
+stagingResolved=$dest/Package.resolved
+
+# Convert version 1 to version 2 because its pins `schema` differs.
+# Version 3 has the same pins schema, so it is already compatible.
+if [ "$(jq --raw-output '.version' < "$resolved")" = "1" ]; then
+  jq '
+     {
+         pins: [
+             .object.pins[] | {
+                 identity: .package,
+                 kind: "remoteSourceControl",
+                 location: .repositoryURL,
+                 state: .state
+             }
+         ],
+         version: 2
+     }
+  ' < "$resolved" > "$stagingResolved"
+else
+  cp "$resolved" "$stagingResolved"
+fi
+
+if [ -n "$(jq --raw-output '.pins[] | select(.kind != "remoteSourceControl")' < "$stagingResolved")" ]; then
+  echo "Only Git-based dependencies are supported by fetchSwiftPMDeps"
+  exit 1
+fi
+
+jq --raw-output0 '.pins[] | select(.kind == "remoteSourceControl")' < "$stagingResolved" | while IFS= read -r -d "" pin; do
+  url=$(jq --raw-output '.location' <<< "$pin")
+  name=$(basename "$url" .git)
+  rev=$(jq --raw-output '.state.revision' <<< "$pin")
+  nix-prefetch-git --builder --quiet --fetch-submodules --url "$url" --rev "$rev" --out "$dest/Packages/$name"
+done
