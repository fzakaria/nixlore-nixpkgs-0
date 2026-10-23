From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] movim: move shell scrips to Dash scripts
Date: Fri, 23 Oct 2026 16:21:29 +0000
Message-ID: <577935.patch.87d4602055a9@nixpkgs.nixlore.dev>
In-Reply-To: <577935@nixpkgs.nixlore.dev>
References: <577935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577935/commits/87d4602055a95232494b11bdd53dc1f4ae9efd22
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed size checks for scripts + styles since these tools do minify
which makes the code smaller, but also add shims or fallbacks which
could end up building bigger files. Since compatibility is a good thing,
just `mv`.
---
 pkgs/by-name/mo/movim/package.nix | 85 +++++++++++++++++--------------
 1 file changed, 48 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
index 782f94a926d0..f3ae6bb87838 100644
--- a/pkgs/by-name/mo/movim/package.nix
+++ b/pkgs/by-name/mo/movim/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   fetchFromGitHub,
-  writeShellScript,
+  writers,
+  dash,
+  shellcheck-minimal,
   makeBinaryWrapper,
   gitMinimal,
   php,
@@ -42,6 +44,21 @@ let
     else
       { }
   );
+
+  writeDash =
+    name: text:
+    writers.writeDash name {
+      check =
+        /* sh */ ''
+          target="$out"
+          ${lib.getExe dash} -n "$target"
+        ''
+        + lib.optionalString shellcheck-minimal.compiler.bootstrapAvailable /* sh */ ''
+          ${lib.getExe shellcheck-minimal} --norc --shell=dash --severity=info \
+             --exclude=SC1090,SC1091,SC2016,SC2034,SC2154,SC2164 "$target"
+        ''
+        + ":";
+    } text;
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "movim";
@@ -135,42 +152,36 @@ php.buildComposerProject2 (finalAttrs: {
   '';
 
   preBuild =
-    lib.optionalString minify.script.enable
-      # sh
-      ''
-        find ./public -type f -iname "*.js" -print0 \
-          | xargs -0 -n 1 -P $NIX_BUILD_CORES ${writeShellScript "movim_script_minify" ''
-            file="$1"
-            tmp="$(mktemp)"
-            esbuild $file --minify --target=${lib.escapeShellArg minify.script.target} --outfile=$tmp
-            [ "$(stat -c %s $tmp)" -lt "$(stat -c %s $file)" ] && mv $tmp $file
-          ''}
-      ''
-    +
-      lib.optionalString minify.style.enable
-        # sh
-        ''
-          find ./public -type f -iname "*.css" -print0 \
-            | xargs -0 -n 1 -P $NIX_BUILD_CORES ${writeShellScript "movim_style_minify" ''
-              export BROWSERLIST="${lib.escapeShellArg minify.style.browserslist}"
-              file="$1"
-              tmp="$(mktemp)"
-              lightningcss $file --minify --browserslist --output-file=$tmp
-              [ "$(stat -c %s $tmp)" -lt "$(stat -c %s $file)" ] && mv $tmp $file
-            ''}
-        ''
-    +
-      lib.optionalString minify.svg.enable
-        # sh
-        ''
-          find ./public -type f -iname "*.svg" -a -not -path "*/emojis/*" -print0 \
-            | xargs -0 -n 1 -P $NIX_BUILD_CORES ${writeShellScript "movim_svg_minify" ''
-              file="$1"
-              tmp="$(mktemp)"
-              scour -i $file -o $tmp --disable-style-to-xml --enable-comment-stripping --enable-viewboxing --indent=tab
-              [ "$(stat -c %s $tmp)" -lt "$(stat -c %s $file)" ] && mv $tmp $file
-            ''}
-        '';
+    lib.optionalString minify.script.enable /* bash */ ''
+      find ./public -type f -iname "*.js" -print0 \
+        | xargs -0 -n 1 -P "$NIX_BUILD_CORES" ${writeDash "movim_script_minify" ''
+          file="$1"
+          tmp="$(mktemp)"
+          esbuild "$file" --minify --target=${lib.escapeShellArg minify.script.target} --outfile="$tmp"
+          mv "$tmp" "$file"
+        ''}
+    ''
+    + lib.optionalString minify.style.enable /* bash */ ''
+      find ./public -type f -iname "*.css" -print0 \
+        | xargs -0 -n 1 -P "$NIX_BUILD_CORES" ${writeDash "movim_style_minify" ''
+          export BROWSERLIST="${lib.escapeShellArg minify.style.browserslist}"
+          file="$1"
+          tmp="$(mktemp)"
+          lightningcss "$file" --minify --browserslist --output-file="$tmp"
+          mv "$tmp" "$file"
+        ''}
+    ''
+    + lib.optionalString minify.svg.enable /* bash */ ''
+      find ./public -type f -iname "*.svg" -a -not -path "*/emojis/*" -print0 \
+        | xargs -0 -n 1 -P "$NIX_BUILD_CORES" ${writeDash "movim_svg_minify" ''
+          file="$1"
+          tmp="$(mktemp)"
+          scour -i "$file" -o "$tmp" --disable-style-to-xml --enable-comment-stripping --enable-viewboxing --indent=tab
+          if [ "$(stat -c %s "$tmp")" -lt "$(stat -c %s "$file")" ]; then
+            mv "$tmp" "$file"
+          fi
+        ''}
+    '';
 
   postInstall = ''
     mkdir -p $out/bin
