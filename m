From: "Sean Whitton" <spwhitton@spwhitton.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bintools-wrapper: ld-wrapper: Add a fast path
Date: Thu, 24 Sep 2026 11:38:47 +0000
Message-ID: <566486.patch.19a03fe26dbc@nixpkgs.nixlore.dev>
In-Reply-To: <566486@nixpkgs.nixlore.dev>
References: <566486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566486/commits/19a03fe26dbc93dc1cb18d53010619a472e64cb1
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In testing, this halves the time taken for an Emacs ./configure script from
2:18 to 1:11, when /nix is a FUSE filesystem.

Assisted-by: Anthropic Claude Fable 5
---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index 69e074740c04..433cf7971186 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -207,7 +207,13 @@ if [[ "$NIX_DONT_SET_RPATH_@suffixSalt@" != 1 && "$linkType" != static-pie ]]; t
         # If it is outside the store, resolve symlinks step by step until it falls
         # into the store or it becomes not a symlink.
         # Always canonicalize the path before checking it is in the store or not.
-        if dir2=$(realpath -s "$dir"); then
+        # Fast path: an already-canonical absolute path (the overwhelmingly
+        # common case, e.g. /nix/store/...-foo/lib) is returned unchanged by
+        # realpath -s, so skip the fork+exec and just check existence.
+        if [[ "$dir" == /* && "$dir" != *'//'* && "$dir" != *'/./'* && "$dir" != *'/../'* \
+              && "$dir" != */ && "$dir" != */. && "$dir" != */.. ]]; then
+            if ! [ -e "$dir" ]; then continue; fi
+        elif dir2=$(realpath -s "$dir"); then
             dir="$dir2"
         else
             continue
