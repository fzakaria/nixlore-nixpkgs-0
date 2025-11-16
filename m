From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] patchShebangs: update read-only-script test to catch #462298
Date: Sun, 16 Nov 2025 18:35:27 +0000
Message-ID: <462319.patch.1235e7b379d6@nixpkgs.nixlore.dev>
In-Reply-To: <462319@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319/commits/1235e7b379d6df637e444b58d8193d8671b8c3ac
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/stdenv/patch-shebangs.nix | 33 +++++++++++++++++++----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
index 487d144e7733..6473d1c04f01 100644
--- a/pkgs/test/stdenv/patch-shebangs.nix
+++ b/pkgs/test/stdenv/patch-shebangs.nix
@@ -164,19 +164,30 @@ let
             . ${../../stdenv/generic/setup.sh}
             . ${../../build-support/setup-hooks/patch-shebangs.sh}
             mkdir -p $out/bin
-            echo "#!/bin/bash" > $out/bin/test
-            echo "echo -n hello" >> $out/bin/test
-            chmod 555 $out/bin/test
-            original_perms=$(stat -c %a $out/bin/test)
-            patchShebangs $out/bin/test
-            new_perms=$(stat -c %a $out/bin/test)
-            if ! [ "$original_perms" = "$new_perms" ]; then
-              echo "Permissions changed from $original_perms to $new_perms"
-              exit 1
-            fi
+            for mode in 555 575 755 775
+            do
+              target=$out/bin/test-$mode
+              echo "#!/bin/bash" > "$target"
+              echo "echo -n hello" >> "$target"
+              chmod $mode "$target"
+              if ! [ "$mode" = "$(stat -c %a "$target")" ]; then
+                echo "chmod didn't set up test permissions as expected"
+                exit 1
+              fi
+              original_perms=$(stat -c %a "$target")
+              patchShebangs "$target"
+              new_perms=$(stat -c %a "$target")
+              if ! [ "$original_perms" = "$new_perms" ]; then
+                echo "Permissions changed from $original_perms to $new_perms"
+                exit 1
+              fi
+            done
           ''
         ];
-        assertion = "grep '^#!${lib.getExe earlyBash}' $out/bin/test > /dev/null";
+        # This tests that any of the test files have this line, when we should
+        # really be testing all of them. But it's a little redundant with other
+        # tests anyway.
+        assertion = "grep '^#!${lib.getExe earlyBash}' $out/bin/test-* > /dev/null";
       })
       // {
         meta = { };
