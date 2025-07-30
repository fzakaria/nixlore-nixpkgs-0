From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch-shebangs: fix regression in patching of hard links
Date: Wed, 30 Jul 2025 13:48:01 +0000
Message-ID: <429609.patch.99d4c867b1c0@nixpkgs.nixlore.dev>
In-Reply-To: <429609@nixpkgs.nixlore.dev>
References: <429609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429609/commits/99d4c867b1c08adb77fcdebc120cd49f4e43a2bc
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was discovered with issues related to pnpm that hard links on some
systems, see #426636.

This is a regression introduced by #414448 and #423137.

When `sed -i` is used on a file with hard links, then the file is seperated and only the file named in the command is changed.
---
 .../setup-hooks/patch-shebangs.sh             | 29 +++++-----------
 pkgs/test/stdenv/patch-shebangs.nix           | 34 +++++++++++++++++++
 2 files changed, 43 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 5bd1f5078ad0..1807b8b15ba5 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -124,30 +124,19 @@ patchShebangs() {
                 # escape the escape chars so that sed doesn't interpret them
                 escapedInterpreterLine=${newInterpreterLine//\\/\\\\}
 
-                # Preserve times, see: https://github.com/NixOS/nixpkgs/pull/33281
-                timestamp=$(stat --printf "%y" "$f")
-
                 # Manually create temporary file instead of using sed -i
                 # (sed -i on $out/x creates tmpfile /nix/store/x which fails on macos + sandbox)
-                tmpFile=$(mktemp -t patchShebangs.XXXXXXXXXX)
+                tmpFile="$(mktemp -t patchShebangs.XXXXXXXXXX)"
                 sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpFile"
 
-                # Make original file writable if it is read-only
-                local restoreReadOnly
-                if [[ ! -w "$f" ]]; then
-                    chmod +w "$f"
-                    restoreReadOnly=true
-                fi
-
-                # Replace the original file's content with the patched content
-                # (preserving permissions)
-                cat "$tmpFile" > "$f"
-                rm "$tmpFile"
-                if [[ -n "${restoreReadOnly:-}" ]]; then
-                    chmod -w "$f"
-                fi
-
-                touch --date "$timestamp" "$f"
+                # Preserve permissions
+                chmod --reference="$f" "$tmpFile"
+
+                # Preserve times, see: https://github.com/NixOS/nixpkgs/pull/33281
+                timestamp="$(stat --printf "%y" "$f")"
+                touch --date "$timestamp" "$tmpFile"
+
+                mv "$tmpFile" "$f"
             fi
         fi
     done < <(find "$@" -type f -perm -0100 -print0)
diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
index 653058dca130..2a7609a3c6f9 100644
--- a/pkgs/test/stdenv/patch-shebangs.nix
+++ b/pkgs/test/stdenv/patch-shebangs.nix
@@ -242,6 +242,39 @@ let
       // {
         meta = { };
       };
+
+    dereferences-hard-links = (derivation {
+      name = "dereferences-hard-links";
+
+        system = stdenv.buildPlatform.system;
+        builder = "${stdenv.__bootPackages.stdenv.__bootPackages.bashNonInteractive}/bin/bash";
+        initialPath = [
+          stdenv.__bootPackages.stdenv.__bootPackages.coreutils
+        ];
+        strictDeps = false;
+        args = [
+          "-c"
+          ''
+            set -euo pipefail
+            . ${../../stdenv/generic/setup.sh}
+            . ${../../build-support/setup-hooks/patch-shebangs.sh}
+            mkdir -p $out/bin
+            # Create a script with binary data after the shebang
+            echo "#!/bin/bash" > $out/bin/test
+            chmod +x $out/bin/test
+            ln $out/bin/test $out/hard-link
+            patchShebangs $out/bin/test
+            if grep '^#!${stdenv.shell}' $out/hard-link > /dev/null; then
+              echo "Patching leaked to hard link"
+              exit 1
+            fi
+          ''
+        ];
+        assertion = "grep '^#!${stdenv.shell}' $out/bin/test > /dev/null";
+      })
+      // {
+        meta = { };
+      };
   };
 in
 stdenv.mkDerivation {
@@ -258,6 +291,7 @@ stdenv.mkDerivation {
       preserves-read-only
       preserves-timestamp
       preserves-binary-data
+      dereferences-hard-links
       ;
   };
   buildCommand = ''
