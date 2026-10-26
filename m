From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aggregateModules: Fix no-module case
Date: Mon, 26 Oct 2026 20:55:00 +0000
Message-ID: <579390.patch.c52845fab715@nixpkgs.nixlore.dev>
In-Reply-To: <579390@nixpkgs.nixlore.dev>
References: <579390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579390/commits/c52845fab715792d998b63a03e91a880ccadba51
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 4c2edecc43ffdb7b8d1ae80a2872e436fdd34b67 ("aggregateModules:
Restrict pathsToLink") made it so the no-module branch is never taken
because $out/lib/modules always exists.

Fix the condition by checking if the number of files in $out/lib/modules
is zero instead. This will also still work if buildEnv is modified so
that the pathsToLink are not created if they don't exist in the paths.

I also changed the messages printed by the script to be clearer and
wrapped the script in a subshell to prevent nullglob and extglob
from leaking to the rest of the builder and the exit from exiting the
builder.
---
 pkgs/os-specific/linux/kmod/aggregator.nix | 72 +++++++++++++---------
 1 file changed, 43 insertions(+), 29 deletions(-)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index e28613c9cd01..1c9a439a10e2 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -21,34 +21,48 @@ buildEnv {
   };
 
   postBuild = ''
-    if ! test -d "$out/lib/modules"; then
-      echo "No modules found."
-      # To support a kernel without modules
-      exit 0
-    fi
-
-    kernelVersion=$(cd $out/lib/modules && ls -d *)
-    if test "$(echo $kernelVersion | wc -w)" != 1; then
-       echo "inconsistent kernel versions: $kernelVersion"
-       exit 1
-    fi
-
-    echo "kernel version is $kernelVersion"
-
-    shopt -s extglob
-
-    # Regenerate the depmod map files.  Be sure to pass an explicit
-    # kernel version number, otherwise depmod will use `uname -r'.
-    if test -w $out/lib/modules/$kernelVersion; then
-        rm -f $out/lib/modules/$kernelVersion/modules.!(builtin*|order*|cer)
-        depmod -b $out -C $out/etc/depmod.d -a $kernelVersion
-        cd -- "$out/lib/modules/$kernelVersion"
-
-        # Merge the single‐module certificates for external modules.
-        cp --no-preserve=mode,ownership --remove-destination \
-          -- "$(readlink -f modules.cer)" modules.cer
-        sed "1,$(wc -l < modules.order)d; s/\.ko.*/.ko.cer/" modules.dep \
-            | xargs -d'\n' cat >> modules.cer
-    fi
+    (
+      shopt -s nullglob extglob
+
+      kernelVersions=("$out"/lib/modules/*)
+      kernelVersions=("''${kernelVersions[@]#"$out"/lib/modules/}")
+
+      if [ ''${#kernelVersions[@]} -eq 0 ]; then
+        echo "No modules found. Skipping depmod and module certificate merging."
+        exit 0
+      elif [ ''${#kernelVersions[@]} -gt 1 ]; then
+        echo "Failing because lib/modules contains more than one kernel version: $(IFS=', ' && echo "''${kernelVersions[*]}")" >&2
+        exit 1
+      fi
+
+      kernelVersion="''${kernelVersions[0]}"
+
+      echo "Kernel version: $kernelVersion"
+
+      modulesDir="$out/lib/modules/$kernelVersion"
+
+      # When there is only one input path that contains a
+      # lib/modules/$kernelVersion directory, $modulesDir is a symlink to that
+      # directory and there is no need to run depmod or to recreate modules.cer.
+      [ -h "$modulesDir" ] && exit 0
+
+      echo "Module directories from multiple input paths were merged. Running depmod and merging module certificates..."
+
+      cd -- "$modulesDir"
+
+      # Bash parses the subshell entirely before extglob is enabled. eval makes
+      # Bash parse the command with extglob enabled.
+      eval 'rm -f modules.!(builtin*|order*|cer)'
+
+      # Regenerate the depmod map files. Be sure to pass an explicit
+      # kernel version number, otherwise depmod will use `uname -r'.
+      depmod -b "$out" -C "$out/etc/depmod.d" -a "$kernelVersion"
+
+      # Merge the single‐module certificates for external modules.
+      cp --no-preserve=mode,ownership --remove-destination \
+        -- "$(readlink -f modules.cer)" modules.cer
+      sed "1,$(wc -l < modules.order)d; s/\.ko.*/.ko.cer/" modules.dep \
+          | xargs -d'\n' cat >> modules.cer
+    )
   '';
 }
