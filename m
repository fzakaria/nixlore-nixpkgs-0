From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] landrun: 0.1.15 -> 0.1.17
Date: Sat, 19 Sep 2026 13:40:40 +0000
Message-ID: <564927.patch.e3a41018934e@nixpkgs.nixlore.dev>
In-Reply-To: <564927@nixpkgs.nixlore.dev>
References: <564927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564927/commits/e3a41018934e0ce35e6fc4990e7ff3d21e54c1d5
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`landrun`'s last version (`0.1.15`) was surprisingly not in the GitHub releases,
but the `0.1.16` and `0.1.17` are: https://github.com/Zouuup/landrun/releases

This includes breaking changes, as the new versions added more
sandboxing options, which are all denied by default (so e.g. UNIX domain
socket access would now fail, where it previously was not denied).
Therefore, I added this update to the release notes.
---
 doc/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/la/landrun/package.nix  | 19 +++++++++----------
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 863f2ceaba9b..2bedbcf1e562 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -77,6 +77,8 @@
 
 - `jmtpfs` has been removed due to lack of maintenance and fuse3 support.
 
+- `landrun` was updated to `0.1.17`, which included breaking changes, reference the [breaking changes](https://github.com/Zouuup/landrun/releases/tag/v0.1.17) section in the `landrun` release notes.
+
 - `libgdata` has been removed, as it was archived upstream and relied on the insecure libsoup 2.4.
 
 - `mcphost` has been removed, as it was archived upstream and declared unmaintained.
diff --git a/pkgs/by-name/la/landrun/package.nix b/pkgs/by-name/la/landrun/package.nix
index 9396d9985a02..00c15a6177b8 100644
--- a/pkgs/by-name/la/landrun/package.nix
+++ b/pkgs/by-name/la/landrun/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "landrun";
-  version = "0.1.15";
+  version = "0.1.17";
 
   src = fetchFromGitHub {
     owner = "Zouuup";
     repo = "landrun";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yfK7Q3FKXp5pXVBNV0w/vN0xuoaTxWCq19ziBQnLapg=";
+    hash = "sha256-BjIRO5qDd5lnNZEE8gmMJP0CN6ZOAIFEb/DzDRD2fu8=";
   };
 
   # Test script requires lots of patching for build sandbox.
@@ -31,7 +31,6 @@ buildGoModule (finalAttrs: {
       --replace-fail '--rox /usr' '--rox ${builtins.storeDir}' \
       --replace-fail '--ro /usr/bin' "" \
       --replace-fail '#!/bin/bash' '#!${stdenv.shell}' \
-      --replace-fail '/usr/bin/true' '$(which true)' \
       --replace-fail 'ls /usr | grep bin' '$(which ls) / | $(which grep) build' \
       --replace-fail 'ls /usr' '$(which ls) /build' \
       --replace-fail 'cat ' '$(which cat) ' \
@@ -44,7 +43,7 @@ buildGoModule (finalAttrs: {
       --replace-fail 'run_test "Root path' 'false && run_test "Root path'
   '';
 
-  vendorHash = "sha256-Bs5b5w0mQj1MyT2ctJ7V38Dy60moB36+T8TFH38FA08=";
+  vendorHash = "sha256-gmmXTffuHFPbPKNY2DrFApXT2xazwnvmM4/aQiepMuY=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [
@@ -54,13 +53,13 @@ buildGoModule (finalAttrs: {
   postInstallCheck = ''
     # only check functionality if the builder supports it (Linux 5.13+)
     set +e
-    $out/bin/landrun --best-effort --rox ${builtins.storeDir} sh -c 'exit'
+    $out/bin/landrun --best-effort --rox ${builtins.storeDir} -- sh -c 'exit'
     [[ $? != 0 ]] && set -e && return
     set -e
 
     # only run upstream tests if the builder supports all features (Linux 6.7+)
     set +e
-    $out/bin/landrun --rox ${builtins.storeDir} sh -c 'exit'
+    $out/bin/landrun --rox ${builtins.storeDir} -- sh -c 'exit'
     [[ $? == 0 ]] && set -e && export PATH=$out/bin:"$PATH" && ./test.sh --use-system
     set -e
 
@@ -71,20 +70,20 @@ buildGoModule (finalAttrs: {
     echo content > dir1/file1
 
     set +e
-    $out/bin/landrun --best-effort --rox ${builtins.storeDir} sh -c '< dir1/file1'
+    $out/bin/landrun --best-effort --rox ${builtins.storeDir} -- sh -c '< dir1/file1'
     [[ $? == 0 ]] && die
     set -e
 
-    $out/bin/landrun --best-effort --rox ${builtins.storeDir} --ro ./dir1 --env PATH sh -c 'cat dir1/file1' \
+    $out/bin/landrun --best-effort --rox ${builtins.storeDir} --ro ./dir1 --env PATH -- sh -c 'cat dir1/file1' \
       | grep content > /dev/null
 
     set +e
-    $out/bin/landrun --best-effort --rox ${builtins.storeDir} --ro ./dir1 sh -c 'echo x > dir1/file1'
+    $out/bin/landrun --best-effort --rox ${builtins.storeDir} --ro ./dir1 -- sh -c 'echo x > dir1/file1'
     [[ $? == 0 ]] && die
     set -e
     cat dir1/file1 | grep content > /dev/null
 
-    $out/bin/landrun --best-effort --rox ${builtins.storeDir} --rw ./dir1 sh -c 'echo x > dir1/file1'
+    $out/bin/landrun --best-effort --rox ${builtins.storeDir} --rw ./dir1 -- sh -c 'echo x > dir1/file1'
     cat dir1/file1 | grep x > /dev/null
 
     popd
