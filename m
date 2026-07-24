From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests.problems: only match on the error message
Date: Fri, 24 Jul 2026 09:48:56 +0000
Message-ID: <545182.patch.717e330f8efd@nixpkgs.nixlore.dev>
In-Reply-To: <545182@nixpkgs.nixlore.dev>
References: <545182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545182/commits/717e330f8efda3c9227c39818a58e3ffeb1b0263
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This drops matching on the truncated stack trace marker as that only
appears if the stack trace is actually long enough. In some cases the
stack trace is simply too short so Nix prints it out entirely. Then
the tests fail and I'm unhappy.

This was caused by a90d993610ce which to the best of my understanding
forces the error message very early in the eval and thus doesn't have
a very long stack trace.
---
 pkgs/test/problems/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/test/problems/default.nix b/pkgs/test/problems/default.nix
index e65606362376..66fa3312c32e 100644
--- a/pkgs/test/problems/default.nix
+++ b/pkgs/test/problems/default.nix
@@ -50,10 +50,15 @@ lib.mapAttrs (
       echo "$?" > $out/code
       echo "Command exited with code $(<$out/code)"
       remove-references-to -t ${nixFile} $out/stderr
-      if grep '(stack trace truncated.*)' $out/stderr; then
-        sed -i -n '/(stack trace truncated.*)/,$ p' $out/stderr
-      fi
+
       sed -i 's/^       //' $out/stderr
+
+      # extract only from the error message to the end, sometimes the stack
+      # traces are too short for nix to truncate them and then we've false
+      # negative CI results due to unrelated changes in nixpkgs.
+      if grep -q '^error: .' $out/stderr; then
+        sed -i -n '/^error: ./,$ p' $out/stderr
+      fi
     '';
     checker = runCommand "test-problems-check-${name}" { } ''
       if ! PAGER=cat ${lib.getExe gitMinimal} diff --no-index ${
