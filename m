From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bintools-wrapper: look at each library directory only once
Date: Wed, 28 Oct 2026 21:30:34 +0000
Message-ID: <580240.patch.86b140891039@nixpkgs.nixlore.dev>
In-Reply-To: <580240@nixpkgs.nixlore.dev>
References: <580240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580240/commits/86b140891039eb043d406142cf263d65a987d113
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same library directory is often passed to the linker many times,
such as from NIX_LDFLAGS, and ld-wrapper resolved it and looked for
libraries in it each time, though it gives the same result each time:
either the directory is already in the rpath, or it has none of the
libraries.  Skip directories that ld-wrapper has already looked at,
as #553221 proposed.

Linking an empty C program with 200 store library directories, each
passed 8 times, now takes about 0.26 s instead of 0.83 s, in a VM where
starting a process is slow (and 9.1 s before the previous commit).

Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 07471541662478c77f3b09161032281359dc2079)
---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index 75a80a0a55d5..f85c448ba4f6 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -200,8 +200,14 @@ if [[ "$NIX_DONT_SET_RPATH_@suffixSalt@" != 1 && "$linkType" != static-pie ]]; t
     # so, add the directory to the rpath.
     # It's important to add the rpath in the order of -L..., so
     # the link time chosen objects will be those of runtime linking.
-    declare -A rpaths
+    declare -A rpaths seenLibDirs
     for dir in ${libDirs+"${libDirs[@]}"}; do
+        # The same directory is often passed many times, such as from
+        # NIX_LDFLAGS; it would give the same result each time.
+        if [ -n "${seenLibDirs[$dir]:-}" ]; then
+            continue
+        fi
+        seenLibDirs["$dir"]=1
         # Find where the directory is, following symlinks outside the store,
         # and in it only where needed; see resolveLibDir.  Skip directories
         # that do not exist, in which the linker cannot find libraries either.
