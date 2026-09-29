From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s6: add partial build support
Date: Tue, 29 Sep 2026 03:48:23 +0000
Message-ID: <568105.patch.b46cf6ef910b@nixpkgs.nixlore.dev>
In-Reply-To: <568105@nixpkgs.nixlore.dev>
References: <568105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568105/commits/b46cf6ef910b1e2c9a6e9784d601d9d06592e919
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8d58cf650e0a154df1368fe7299d580f47cb98e5)
---
 .../skaware-packages/s6/default.nix           | 32 ++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/skaware-packages/s6/default.nix b/pkgs/development/skaware-packages/s6/default.nix
index 6309193d3b81..afda636f4128 100644
--- a/pkgs/development/skaware-packages/s6/default.nix
+++ b/pkgs/development/skaware-packages/s6/default.nix
@@ -4,6 +4,7 @@
   skalibs,
   execline,
   execlineSupport ? true,
+  components ? null,
 }:
 
 skawarePackages.buildPackage {
@@ -38,6 +39,31 @@ skawarePackages.buildPackage {
     execline
   ];
 
+  postPatch = lib.optionalString (components != null) ''
+    for d in ${lib.escapeShellArgs components}; do
+      if [ ! -d "src/$d" ]; then
+        echo "s6: components: no such program group: src/$d" >&2
+        exit 1
+      fi
+    done
+
+    keep=$(awk -v groups=${lib.escapeShellArg (toString components)} '
+      BEGIN { n = split(groups, g, " "); for (i = 1; i <= n; i++) want[g[i]] = 1 }
+      /^[a-zA-Z0-9_.-]+: src\// {
+        prog = $1; sub(/:$/, "", prog)
+        dir = $2; sub(/^src\//, "", dir); sub(/\/.*$/, "", dir)
+        if (dir in want) print prog
+      }
+    ' package/deps.mak | sort -u | tr '\n' ' ')
+
+    if [ -z "$keep" ]; then
+      echo "s6: components: matched no programs" >&2
+      exit 1
+    fi
+
+    echo "BIN_TARGETS := \$(filter $keep,\$(BIN_TARGETS))" >> package/targets.mak
+  '';
+
   # TODO: nsss support
   configureFlags = [
     "--libdir=${placeholder "out"}/lib"
@@ -56,8 +82,12 @@ skawarePackages.buildPackage {
     # remove all s6 executables from build directory
     rm $(find -type f -mindepth 1 -maxdepth 1 -executable)
     rm libs6.*
+  ''
+  # libs6auto is only built when execline is available.
+  + lib.optionalString execlineSupport ''
     rm ./libs6auto.a.xyzzy
-
+  ''
+  + ''
     mv doc $doc/share/doc/s6/html
     mv examples $doc/share/doc/s6/examples
   '';
