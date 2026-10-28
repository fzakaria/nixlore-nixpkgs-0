From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bintools-wrapper: skip resolving most store library directories
Date: Wed, 28 Oct 2026 21:30:35 +0000
Message-ID: <580240.patch.dff6a2d844fe@nixpkgs.nixlore.dev>
In-Reply-To: <580240@nixpkgs.nixlore.dev>
References: <580240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580240/commits/dff6a2d844fe58b3b5d3c62d183e1a55ed1f1ec9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most library directories are paths in the store with no `.`, `..` or
empty components, which resolveLibDir leaves as they are, since it
follows a symlink in the store only before `..`, and never resolves the
store itself or its ancestors.  Return those right away, rather than
looking at them one component at a time.

Linking an empty C program with 1500 different store library
directories now takes about 0.44 s instead of 0.52 s, in a VM where
starting a process is slow.

Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 66c2f4ae423916ac91a7e5c00ebb33792cd42cc0)
---
 pkgs/build-support/wrapper-common/utils.bash | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index 3f4592879ef9..0d3864a9c664 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -162,6 +162,12 @@ expandResponseParams() {
 # Fails if there are too many symlinks.
 resolveLibDir() {
     local rest="$1/" component link target links=0
+    # The common case: a path in the store with no `.`, `..` or empty
+    # components is already resolved, since it has no symlink to follow.
+    if [[ "$1" == "${NIX_STORE:-}"/* && "$1/" != */./* && "$1/" != */../* && "$1/" != *//* ]]; then
+        resolvedPath="$1"
+        return
+    fi
     if [[ "$rest" != /* ]]; then
         rest="$PWD/$rest"
     fi
