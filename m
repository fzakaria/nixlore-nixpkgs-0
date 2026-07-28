From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcoredbg: expose only executables to bin, add update script
Date: Tue, 28 Jul 2026 09:27:49 +0000
Message-ID: <546603.patch.f75277132966@nixpkgs.nixlore.dev>
In-Reply-To: <546603@nixpkgs.nixlore.dev>
References: <546603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546603/commits/f75277132966a2c24d17013218c575cb55e0e7de
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcoredbg/package.nix | 27 ++++++---
 pkgs/by-name/ne/netcoredbg/update.sh   | 78 ++++++++++++++++++++++++++
 2 files changed, 98 insertions(+), 7 deletions(-)
 create mode 100755 pkgs/by-name/ne/netcoredbg/update.sh

diff --git a/pkgs/by-name/ne/netcoredbg/package.nix b/pkgs/by-name/ne/netcoredbg/package.nix
index cbfac3b69565..4b40138ccab3 100644
--- a/pkgs/by-name/ne/netcoredbg/package.nix
+++ b/pkgs/by-name/ne/netcoredbg/package.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   dotnetCorePackages,
   buildDotnetModule,
+  makeWrapper,
   netcoredbg,
   testers,
 }:
@@ -18,11 +19,12 @@ let
   hash = "sha256-Ci4GwHYTCn7BoEG73WsjxyplCCThSF5uVi39lLVZDXY=";
 
   coreclr-version = "v10.0.1";
+  coreclr-hash = "sha256-pVcLvew3THRqXgKMVO6jTZyPP06R46KZPMpYdiM3yXU=";
   coreclr-src = fetchFromGitHub {
     owner = "dotnet";
     repo = "runtime";
     rev = coreclr-version;
-    hash = "sha256-pVcLvew3THRqXgKMVO6jTZyPP06R46KZPMpYdiM3yXU=";
+    hash = coreclr-hash;
     name = "coreclr";
   };
 
@@ -92,18 +94,29 @@ stdenv.mkDerivation {
   # include source here so that autoPatchelfHook can do it's job
   src = managed;
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ (lib.getLib stdenv.cc.cc) ];
   installPhase = ''
-    mkdir -p $out/share/netcoredbg $out/bin
-    cp ${unmanaged}/* $out/share/netcoredbg
-    cp ./lib/netcoredbg/* $out/share/netcoredbg
-    # darwin won't work unless we link all files
-    ln -s $out/share/netcoredbg/* "$out/bin/"
+    runHook preInstall
+
+    mkdir -p $out/libexec/netcoredbg
+    cp ${unmanaged}/* $out/libexec/netcoredbg
+    cp ./lib/netcoredbg/* $out/libexec/netcoredbg
+
+    # netcoredbg loads libdbgshim and ManagedPart.dll from the directory of its own
+    # executable. Use a wrapper: exec'ing the real path keeps the lookup inside
+    # $out/libexec/netcoredbg on both platforms.
+    makeWrapper $out/libexec/netcoredbg/netcoredbg $out/bin/netcoredbg
+
+    runHook postInstall
   '';
 
   passthru = {
     inherit (managed) fetch-deps;
+    updateScript = ./update.sh;
     tests.version = testers.testVersion {
       package = netcoredbg;
       command = "netcoredbg --version";
diff --git a/pkgs/by-name/ne/netcoredbg/update.sh b/pkgs/by-name/ne/netcoredbg/update.sh
new file mode 100755
index 000000000000..3922e25906df
--- /dev/null
+++ b/pkgs/by-name/ne/netcoredbg/update.sh
@@ -0,0 +1,78 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p nix git gnused coreutils
+
+set -euo pipefail
+
+dir=$(dirname "$(readlink -f "$0")")
+pkg=$dir/package.nix
+nixpkgs=$(readlink -f "$dir/../../../..")
+
+# Reads `  <name> = "<value>";` from package.nix.
+getVar() {
+  sed -n "s/^  $1 = \"\(.*\)\";\$/\1/p" "$pkg"
+}
+
+setVar() {
+  sed -i "s|^  $1 = \".*\";\$|  $1 = \"$2\";|" "$pkg"
+}
+
+prefetchSri() {
+  nix hash convert --hash-algo sha256 --to sri \
+    "$(nix-prefetch-url --unpack --type sha256 "$1" 2>/dev/null)"
+}
+
+# latestTag <owner/repo> <ref glob> <regex>
+latestTag() {
+  local tag
+  tag=$(git ls-remote --tags --refs "https://github.com/$1" "refs/tags/$2" |
+    sed 's|.*refs/tags/||' |
+    grep -E "$3" |
+    sort -V |
+    tail -1)
+
+  if [[ -z $tag ]]; then
+    echo "netcoredbg: no release tag matching '$2' in $1" >&2
+    return 1
+  fi
+  printf '%s\n' "$tag"
+}
+
+oldRelease=$(getVar release)
+oldBuild=$(getVar build)
+oldCoreclr=$(getVar coreclr-version)
+
+# netcoredbg tags its releases `<release>-<build>`, e.g. `3.2.0-1092`.
+latest=$(latestTag Samsung/netcoredbg '*' '^[0-9]+\.[0-9]+\.[0-9]+-[0-9]+$')
+newRelease=${latest%-*}
+newBuild=${latest##*-}
+
+series=${oldCoreclr%.*}
+newCoreclr=$(latestTag dotnet/runtime "$series.*" '^v[0-9]+\.[0-9]+\.[0-9]+$')
+
+changed=0
+
+if [[ $latest != "$oldRelease-$oldBuild" ]]; then
+  echo "netcoredbg: $oldRelease-$oldBuild -> $latest"
+  setVar release "$newRelease"
+  setVar build "$newBuild"
+  setVar hash "$(prefetchSri "https://github.com/Samsung/netcoredbg/archive/refs/tags/$latest.tar.gz")"
+  changed=1
+else
+  echo "netcoredbg: already at $oldRelease-$oldBuild"
+fi
+
+if [[ $newCoreclr != "$oldCoreclr" ]]; then
+  echo "netcoredbg: coreclr $oldCoreclr -> $newCoreclr"
+  setVar coreclr-version "$newCoreclr"
+  setVar coreclr-hash "$(prefetchSri "https://github.com/dotnet/runtime/archive/refs/tags/$newCoreclr.tar.gz")"
+  changed=1
+else
+  echo "netcoredbg: coreclr already at $oldCoreclr"
+fi
+
+if ((changed == 0)); then
+  exit 0
+fi
+
+echo "netcoredbg: regenerating deps.json"
+"$(nix-build "$nixpkgs" --attr netcoredbg.fetch-deps --no-out-link)"
