From: "Michael Raitza" <spacefrogg-git@spacefrogg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] factor-lang: Add i686-linux architecture support
Date: Wed, 14 Oct 2026 09:43:01 +0000
Message-ID: <573955.patch.275edd7c71a6@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955/commits/275edd7c71a6cfa8375c742039630868031becb4
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../factor-lang/test/hello-world/default.nix  |  2 +
 .../compilers/factor-lang/unwrapped.nix       | 68 +++++++++++++++++--
 .../compilers/factor-lang/wrapper.nix         |  6 ++
 3 files changed, 71 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/factor-lang/test/hello-world/default.nix b/pkgs/development/compilers/factor-lang/test/hello-world/default.nix
index a84260381291..bc0ec028faed 100644
--- a/pkgs/development/compilers/factor-lang/test/hello-world/default.nix
+++ b/pkgs/development/compilers/factor-lang/test/hello-world/default.nix
@@ -51,6 +51,8 @@ runCommandLocal "assert-factor-hello-world"
     if [ "$output" != "$expected" ]; then
       echo "FAIL: expected “$expected”; got “$output”" >&2
       exit 1
+    else
+      printf "Test output\n---\n%s\n---\n" "$output"
     fi
     touch "$out"
   ''
diff --git a/pkgs/development/compilers/factor-lang/unwrapped.nix b/pkgs/development/compilers/factor-lang/unwrapped.nix
index 7a5e72a320c6..1f5955ae86a5 100644
--- a/pkgs/development/compilers/factor-lang/unwrapped.nix
+++ b/pkgs/development/compilers/factor-lang/unwrapped.nix
@@ -79,13 +79,68 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $XDG_CACHE_HOME
   '';
 
-  makeTarget = "linux-x86-64";
+  archParameters =
+    with stdenv.hostPlatform;
+    let
+      os =
+        if isDarwin then
+          "macos"
+        else if isWindows then
+          "windows"
+        else if isFreeBSD then
+          "freebsd"
+        else
+          "linux";
+      unixOrWin = if isWindows then "windows" else "unix";
+      arch =
+        if isAarch64 then
+          {
+            a = "arm";
+            b = "64";
+          }
+        else if isRiscV then
+          {
+            a = "riscv";
+            b = if isRiscV32 then "32" else "64";
+          }
+        else if isx86 then
+          {
+            a = "x86";
+            b = if isx86_32 then "32" else "64";
+          }
+        else
+          throw "Unsupported platform architecture";
+    in
+    {
+      bootImage = "${unixOrWin}-${arch.a}.${arch.b}";
+      makeTarget = "${os}-${arch.a}-${arch.b}";
+      binaries =
+        if isDarwin then
+          [
+            "factor"
+            "Factor.app"
+            "libfactor.dylib"
+            "libfactor-ffi-test.dylib"
+          ]
+        else if isUnix then
+          [
+            "factor"
+            "libfactor.a"
+            "libfactor-ffi-test.so"
+          ]
+        else if isWindows then
+          [ "factor.exe" ]
+        else
+          throw "Unsupported platform architecture";
+    };
+
+  makeTarget = finalAttrs.archParameters.makeTarget;
 
   postBuild = ''
     printf "First build from upstream boot image\n" >&2
     ./build.sh bootstrap
     printf "Rebuild boot image\n" >&2
-    ./factor -script -e='"unix-x86.64" USING: system bootstrap.image memory ; make-image save 0 exit'
+    ./factor -script -e='"${finalAttrs.archParameters.bootImage}" USING: system bootstrap.image memory ; make-image save 0 exit'
     printf "Second build from local boot image\n" >&2
     ./build.sh bootstrap
   '';
@@ -93,8 +148,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/lib/factor
-    cp -r factor factor.image libfactor.a libfactor-ffi-test.so \
-        boot.unix-*.image LICENSE.txt README.md basis core extra misc \
+    cp -r factor.image ${lib.concatStringsSep " " finalAttrs.archParameters.binaries} \
+        boot.${finalAttrs.archParameters.bootImage}.image LICENSE.txt README.md basis core extra misc \
         $out/lib/factor
   ''
   + optionalString (versionOlder finalAttrs.version "0.101") ''
@@ -124,6 +179,9 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       spacefrogg
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
   };
 })
diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
index 28339d54a833..10cfeb525005 100644
--- a/pkgs/development/compilers/factor-lang/wrapper.nix
+++ b/pkgs/development/compilers/factor-lang/wrapper.nix
@@ -18,6 +18,7 @@
   libGL,
   libGLU,
   gtk4,
+  gtk3,
   libepoxy,
   librsvg,
   graphviz,
@@ -81,6 +82,11 @@ let
             gtk2-x11
             gtkglext
           ]
+        else if (stdenv.hostPlatform.isx86_32) then
+          [
+            gtk3
+            libepoxy
+          ]
         else
           [
             gtk4
