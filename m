From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: misc fixes for new default standalone build
Date: Thu, 13 Nov 2025 14:30:55 +0000
Message-ID: <461265.patch.ed6956e23fe9@nixpkgs.nixlore.dev>
In-Reply-To: <461265@nixpkgs.nixlore.dev>
References: <461265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461265/commits/ed6956e23fe94696d1e8544a34ce47e3f7415733
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fish no longer sources most files in `$out/share/fish` with 4.2.0, and
instead embeds these files in the fish binary itself:

> The standalone build mode has been made the default. This means that
> the files in $CMAKE_INSTALL_PREFIX/share/fish will not be used
> anymore, except for HTML docs. As a result, future upgrades will no
> longer break running shells if one of fish’s internal helper functions
> has been changed in the updated version. For now, the data files are
> still installed redundantly, to prevent upgrades from breaking
> already-running shells. To reverse this change (which should not be
> necessary), patch out the embed-data feature from cmake/Rust.cmake.
> This option will be removed in future.

This means that any changes to these files now have to be made the input
before the build system tries to embed them.
---
 pkgs/by-name/fi/fish/package.nix | 61 ++++++++++++++++----------------
 1 file changed, 31 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 30973f400d7d..8e4eb382bd41 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -240,6 +240,36 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isDarwin) ''
     # This test seems to consistently fail on aarch64 and darwin
     rm tests/checks/cd.fish
+  ''
+  + ''
+    substituteInPlace share/functions/grep.fish \
+      --replace-fail "command grep" "command ${lib.getExe gnugrep}"
+
+    substituteInPlace share/completions/{sudo.fish,doas.fish} \
+      --replace-fail "/usr/local/sbin /sbin /usr/sbin" ""
+  ''
+  + lib.optionalString usePython ''
+    cat > share/functions/__fish_anypython.fish <<EOF
+    # localization: skip(private)
+    function __fish_anypython
+        echo ${python3.interpreter}
+        return 0
+    end
+    EOF
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    for cur in share/functions/*.fish; do
+      substituteInPlace "$cur" \
+        --replace-quiet '/usr/bin/getent' '${lib.getExe getent}' \
+        --replace-quiet 'awk' '${lib.getExe' gawk "awk"}'
+    done
+    for cur in share/completions/*.fish; do
+      substituteInPlace "$cur" \
+        --replace-quiet 'awk' '${lib.getExe' gawk "awk"}'
+    done
+  ''
+  + ''
+    tee -a share/__fish_build_paths.fish.in < ${fishPreInitHooks}
   '';
 
   outputs = [
@@ -338,37 +368,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  postInstall = ''
-    substituteInPlace "$out/share/fish/functions/grep.fish" \
-      --replace-fail "command grep" "command ${lib.getExe gnugrep}"
-
-    substituteInPlace $out/share/fish/completions/{sudo.fish,doas.fish} \
-      --replace-fail "/usr/local/sbin /sbin /usr/sbin" ""
-  ''
-  + lib.optionalString usePython ''
-    cat > $out/share/fish/functions/__fish_anypython.fish <<EOF
-    function __fish_anypython
-        echo ${python3.interpreter}
-        return 0
-    end
-    EOF
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    for cur in $out/share/fish/functions/*.fish; do
-      substituteInPlace "$cur" \
-        --replace-quiet '/usr/bin/getent' '${lib.getExe getent}' \
-        --replace-quiet 'awk' '${lib.getExe' gawk "awk"}'
-    done
-    for cur in $out/share/fish/completions/*.fish; do
-      substituteInPlace "$cur" \
-        --replace-quiet 'awk' '${lib.getExe' gawk "awk"}'
-    done
-  ''
-  + lib.optionalString useOperatingSystemEtc ''
+  postInstall = lib.optionalString useOperatingSystemEtc ''
     tee -a $out/etc/fish/config.fish < ${etcConfigAppendix}
-  ''
-  + ''
-    tee -a $out/share/fish/__fish_build_paths.fish < ${fishPreInitHooks}
   '';
 
   meta = {
