From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] tests.trivial-builders.writeTextFile: make extensible
Date: Mon, 27 Apr 2026 15:43:37 +0000
Message-ID: <514080.patch.63174018df9e@nixpkgs.nixlore.dev>
In-Reply-To: <514080@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080/commits/63174018df9eee5ea24b43ad062dfbf845a36471
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/test/write-text-file.nix | 109 +++++++++---------
 1 file changed, 56 insertions(+), 53 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/test/write-text-file.nix b/pkgs/build-support/trivial-builders/test/write-text-file.nix
index fe9a2a7fefbd..83a4b6fe3c31 100644
--- a/pkgs/build-support/trivial-builders/test/write-text-file.nix
+++ b/pkgs/build-support/trivial-builders/test/write-text-file.nix
@@ -15,62 +15,65 @@
   runtimeShell,
   writeTextFile,
 }:
-let
-  veryWeirdName = ''here's a name with some "bad" characters, like spaces and quotes'';
-in
-lib.recurseIntoAttrs {
+lib.makeExtensible (
+  final:
+  let
+    veryWeirdName = ''here's a name with some "bad" characters, like spaces and quotes'';
+  in
+  lib.recurseIntoAttrs {
 
-  different-exe-name =
-    let
-      pkg = writeTextFile {
-        name = "bar";
-        destination = "/bin/foo";
-        executable = true;
-        text = ''
-          #!${runtimeShell}
-          echo hi
-        '';
-      };
-    in
-    assert pkg.meta.mainProgram == "foo";
-    assert baseNameOf (lib.getExe pkg) == "foo";
-    assert pkg.name == "bar";
-    runCommand "test-writeTextFile-different-exe-name" { } ''
-      PATH="${lib.makeBinPath [ pkg ]}:$PATH"
-      x=$(foo)
-      [[ "$x" == hi ]]
-      touch $out
-    '';
+    different-exe-name =
+      let
+        pkg = writeTextFile {
+          name = "bar";
+          destination = "/bin/foo";
+          executable = true;
+          text = ''
+            #!${runtimeShell}
+            echo hi
+          '';
+        };
+      in
+      assert pkg.meta.mainProgram == "foo";
+      assert baseNameOf (lib.getExe pkg) == "foo";
+      assert pkg.name == "bar";
+      runCommand "test-writeTextFile-different-exe-name" { } ''
+        PATH="${lib.makeBinPath [ pkg ]}:$PATH"
+        x=$(foo)
+        [[ "$x" == hi ]]
+        touch $out
+      '';
 
-  weird-name = writeTextFile {
-    name = "weird-names";
-    destination = "/etc/${veryWeirdName}";
-    text = "passed!";
-    derivationArgs.postInstallCheck = ''
-      # intentionally hardcode everything here, to make sure
-      # Nix does not mess with file paths
+    weird-name = writeTextFile {
+      name = "weird-names";
+      destination = "/etc/${veryWeirdName}";
+      text = "passed!";
+      derivationArgs.postInstallCheck = ''
+        # intentionally hardcode everything here, to make sure
+        # Nix does not mess with file paths
 
-      name="here's a name with some \"bad\" characters, like spaces and quotes"
-      fullPath="$out/etc/$name"
+        name="here's a name with some \"bad\" characters, like spaces and quotes"
+        fullPath="$out/etc/$name"
 
-      if [ -f "$fullPath" ]; then
-        echo "[PASS] File exists!"
-      else
-        echo "[FAIL] File was not created at expected path!"
-        exit 1
-      fi
+        if [ -f "$fullPath" ]; then
+          echo "[PASS] File exists!"
+        else
+          echo "[FAIL] File was not created at expected path!"
+          exit 1
+        fi
 
-      content=$(<"$fullPath")
-      expected="passed!"
+        content=$(<"$fullPath")
+        expected="passed!"
 
-      if [ "$content" = "$expected" ]; then
-        echo "[PASS] Contents match!"
-      else
-        echo "[FAIL] File contents don't match!"
-        echo "       Expected: $expected"
-        echo "       Got:      $content"
-        exit 2
-      fi
-    '';
-  };
-}
+        if [ "$content" = "$expected" ]; then
+          echo "[PASS] Contents match!"
+        else
+          echo "[FAIL] File contents don't match!"
+          echo "       Expected: $expected"
+          echo "       Got:      $content"
+          exit 2
+        fi
+      '';
+    };
+  }
+)
