From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers.writeNu: fix scripts given as a file
Date: Sun, 04 Oct 2026 19:54:42 +0000
Message-ID: <570257.patch.b1b6be49fec8@nixpkgs.nixlore.dev>
In-Reply-To: <570257@nixpkgs.nixlore.dev>
References: <570257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570257/commits/b1b6be49fec861e082fb4d8cb5cf60fa8f98797b
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: hectorgray <194114763+hectorgray@users.noreply.github.com>
---
 pkgs/build-support/writers/scripts.nix | 14 +++++++-------
 pkgs/build-support/writers/test.nix    | 19 +++++++++++++++++++
 2 files changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index c27938f78b1e..9f2bbd7a8076 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -877,16 +877,16 @@ rec {
   */
   writeNu =
     name: argsOrScript:
-    # Separate the shebang from doc comments attached to `main`.
     if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
-      script:
       makeScriptWriter (
-        argsOrScript // { interpreter = "${lib.getExe pkgs.nushell} --no-config-file"; }
-      ) name "\n${script}"
+        argsOrScript
+        // {
+          # Separate the shebang from doc comments attached to `main`.
+          interpreter = "${lib.getExe pkgs.nushell} --no-config-file\n";
+        }
+      ) name
     else
-      makeScriptWriter {
-        interpreter = "${lib.getExe pkgs.nushell} --no-config-file";
-      } name "\n${argsOrScript}";
+      writeNu name { } argsOrScript;
 
   /**
     Like writeScriptBin but the first line is a shebang to nu
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 63623f8ba236..7ec0d359719d 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -473,6 +473,25 @@ recurseIntoAttrs {
         ''
       )
     );
+
+    nuDocComment =
+      let
+        script = writeNu "test-writers-nushell-path-doc-comment" (
+          writeText "test" ''
+            # Doc comment example
+            def main [] {}
+          ''
+        );
+      in
+      runCommand "test-writers-nushell-path-doc-comment" { } ''
+        ${script} --help > help
+        grep -F "Doc comment example" help
+        if grep -F "#!" help; then
+          echo "shebang included in Nushell doc comment" >&2
+          exit 1
+        fi
+        touch $out
+      '';
   };
 
   data = recurseIntoAttrs {
