From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.writers.makeScriptWriter: init
Date: Wed, 11 Nov 2026 04:42:13 +0000
Message-ID: <586554.patch.ce37e4671a20@nixpkgs.nixlore.dev>
In-Reply-To: <586554@nixpkgs.nixlore.dev>
References: <586554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586554/commits/ce37e4671a20f3f6203e0a73ed1b6b966457196a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks two cases that existing wrappers for the writer don't necessarily
check.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/writers/test.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 91dd57a23763..9e37efbbb8b7 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -8,6 +8,7 @@
   python3Packages,
   rPackages,
   runCommand,
+  runtimeShell,
   testers,
   writers,
   writeText,
@@ -20,6 +21,7 @@ let
 
   inherit (writers)
     makeFSharpWriter
+    makeScriptWriter
     writeBash
     writeBashBin
     writeBabashka
@@ -670,4 +672,25 @@ recurseIntoAttrs {
         fi
       '';
   };
+
+  makeScriptWriter = recurseIntoAttrs {
+    verbatim =
+      let
+        content = "printf '%s\\n' \\\\ 100%";
+        script = makeScriptWriter { interpreter = runtimeShell; } "/bin/verbatim" content;
+      in
+      testers.testEqualContents {
+        assertion = "makeScriptWriter writes content verbatim";
+        actual = "${script}/bin/verbatim";
+        expected = writeText "expected" "#! ${runtimeShell}\n${content}";
+        checkMetadata = false;
+      };
+
+    check-failure = testers.testBuildFailure' {
+      drv = makeScriptWriter {
+        interpreter = runtimeShell;
+        check = "false";
+      } "/bin/check-failure" "echo foo";
+    };
+  };
 }
