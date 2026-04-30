From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mons: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 22:31:32 +0000
Message-ID: <515216.patch.d84ef1e2fe0b@nixpkgs.nixlore.dev>
In-Reply-To: <515216@nixpkgs.nixlore.dev>
References: <515216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515216/commits/d84ef1e2fe0b477872321628a275713776812a60
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream Makefile already substitutes %LIBDIR% with the install
prefix during install, so the previous postPatch (a workaround for
resholve interfering with that substitution) is no longer needed.
liblist.sh ends up at \$out/lib/libshlist/liblist.sh and the script's
\$lib references it directly.

The script's \`command -p[v] xrandr\` lookups use a sanitized default
PATH that doesn't include nix-store paths, so \`xrandr\` is baked in
explicitly via substituteInPlace and the precondition check is
neutralized.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 pkgs/by-name/mo/mons/package.nix | 87 ++++++++++----------------------
 1 file changed, 26 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/mo/mons/package.nix b/pkgs/by-name/mo/mons/package.nix
index 47f846b37559..a6ffddeaa997 100644
--- a/pkgs/by-name/mo/mons/package.nix
+++ b/pkgs/by-name/mo/mons/package.nix
@@ -1,17 +1,17 @@
 {
-  lib,
-  bash,
   coreutils,
   fetchFromGitHub,
   gawk,
   gnugrep,
   gnused,
   help2man,
-  resholve,
+  lib,
+  makeWrapper,
+  stdenvNoCC,
   xrandr,
 }:
 
-resholve.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "mons";
   version = "unstable-2020-03-20";
 
@@ -19,76 +19,41 @@ resholve.mkDerivation {
     owner = "Ventto";
     repo = "mons";
     rev = "375bbba3aa700c8b3b33645a7fb70605c8b0ff0c";
-    sha256 = "19r5y721yrxhd9jp99s29jjvm0p87vl6xfjlcj38bljq903f21cl";
+    hash = "sha256:19r5y721yrxhd9jp99s29jjvm0p87vl6xfjlcj38bljq903f21cl";
     fetchSubmodules = true;
   };
 
-  /*
-    Remove reference to `%LIBDIR%/liblist.sh`. This would be linked to the
-    non-resholved of the library in the final derivation.
+  nativeBuildInputs = [
+    help2man
+    makeWrapper
+  ];
 
-    Patching out the library check; it's bad on multiple levels:
-    1. The check literally breaks if it fails.
-       See https://github.com/Ventto/mons/pull/49
-    2. It doesn't need to do this; source would fail with a
-       sensible message if the script was missing.
-    3. resholve can't wrestle with test/[] (at least until
-       https://github.com/abathur/resholve/issues/78)
-  */
   postPatch = ''
+    # Bake in xrandr's path; the upstream `command -p[v]` lookups use a
+    # sanitized PATH that doesn't include nix-store paths.
     substituteInPlace mons.sh \
-      --replace "lib='%LIBDIR%/liblist.sh'" "" \
-      --replace '[ ! -r "$lib" ] && { "$lib: library not found."; exit 1; }' ""
+      --replace-fail 'XRANDR="$(command -pv xrandr)"' 'XRANDR="${xrandr}/bin/xrandr"' \
+      --replace-fail "command -vp xrandr >/dev/null 2>&1 || { echo 'xrandr: command not found.'; exit 1; }" ":"
   '';
 
-  solutions = {
-    mons = {
-      scripts = [
-        "bin/mons"
-        "lib/libshlist/liblist.sh"
-      ];
-      interpreter = "${bash}/bin/sh";
-      inputs = [
-        bash
-        coreutils
-        gawk
-        gnugrep
-        gnused
-        xrandr
-      ];
-      fix = {
-        "$lib" = [ "lib/libshlist/liblist.sh" ];
-        "$XRANDR" = [ "xrandr" ];
-      };
-      keep = {
-        /*
-          has a whole slate of *flag variables that it sets to either
-          the true or false builtin and then executes...
-        */
-        "$aFlag" = true;
-        "$dFlag" = true;
-        "$eFlag" = true;
-        "$mFlag" = true;
-        "$nFlag" = true;
-        "$oFlag" = true;
-        "$sFlag" = true;
-        "$OFlag" = true;
-        "$SFlag" = true;
-        "$pFlag" = true;
-        "$iFlag" = true;
-        "$xFlag" = true;
-        "$is_flag" = true;
-      };
-    };
-  };
-
-  nativeBuildInputs = [ help2man ];
-
   makeFlags = [
     "DESTDIR=$(out)"
     "PREFIX="
   ];
 
+  postFixup = ''
+    wrapProgram $out/bin/mons \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gawk
+          gnugrep
+          gnused
+          xrandr
+        ]
+      }
+  '';
+
   meta = {
     description = "POSIX Shell script to quickly manage 2-monitors display";
     homepage = "https://github.com/Ventto/mons.git";
