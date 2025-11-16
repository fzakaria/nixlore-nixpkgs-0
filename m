From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] patchShebangs: Test 777 as well
Date: Sun, 16 Nov 2025 18:35:29 +0000
Message-ID: <462319.patch.ff8fbe16e131@nixpkgs.nixlore.dev>
In-Reply-To: <462319@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319/commits/ff8fbe16e131587823c6497a1cf118973221797f
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the test now uses a single patchShebangs invocation for all the
files, since I just found a bug that only arises when processing
multiple files.
---
 pkgs/test/stdenv/patch-shebangs.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
index 6473d1c04f01..12d26ccb5a97 100644
--- a/pkgs/test/stdenv/patch-shebangs.nix
+++ b/pkgs/test/stdenv/patch-shebangs.nix
@@ -164,7 +164,8 @@ let
             . ${../../stdenv/generic/setup.sh}
             . ${../../build-support/setup-hooks/patch-shebangs.sh}
             mkdir -p $out/bin
-            for mode in 555 575 755 775
+            modes=(555 575 755 775 777)
+            for mode in "''${modes[@]}"
             do
               target=$out/bin/test-$mode
               echo "#!/bin/bash" > "$target"
@@ -174,11 +175,17 @@ let
                 echo "chmod didn't set up test permissions as expected"
                 exit 1
               fi
-              original_perms=$(stat -c %a "$target")
-              patchShebangs "$target"
+            done
+            # This is structured as two loops + one patchShebangs so that at
+            # least one test exercises patchShebangs on multiple scripts in one
+            # invocation.
+            patchShebangs $out/bin
+            for mode in "''${modes[@]}"
+            do
+              target=$out/bin/test-$mode
               new_perms=$(stat -c %a "$target")
-              if ! [ "$original_perms" = "$new_perms" ]; then
-                echo "Permissions changed from $original_perms to $new_perms"
+              if ! [ "$mode" = "$new_perms" ]; then
+                echo "Permissions changed from $mode to $new_perms"
                 exit 1
               fi
             done
