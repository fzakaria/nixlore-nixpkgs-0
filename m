From: "lveneris" <tyler@kludgecs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] chromium: support fetching non-git resources in chromiumDeps
Date: Tue, 10 Mar 2026 15:58:08 +0000
Message-ID: <498572.patch.8d9207db7f10@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572/commits/8d9207db7f101f4e5ceaf6ac622adb96a6b540a2
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: AsterisMono <noa@requiem.garden>
---
 .../networking/browsers/chromium/common.nix   | 45 ++++++++++---------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 3c1b22c577ec..fdb2b4be8812 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -365,27 +365,30 @@ let
 
   chromiumDeps = lib.mapAttrs (
     path: args:
-    fetchFromGitiles (
-      removeAttrs args [ "recompress" ]
-      // lib.optionalAttrs args.recompress or false {
-        name = "source.tar.zstd";
-        downloadToTemp = false;
-        passthru.unpack = true;
-        nativeBuildInputs = [ zstd ];
-        postFetch = ''
-          tar \
-            --use-compress-program="zstd -T$NIX_BUILD_CORES" \
-            --sort=name \
-            --mtime="1970-01-01" \
-            --owner=root --group=root \
-            --numeric-owner --mode=go=rX,u+rw,a-s \
-            --remove-files \
-            --directory="$out" \
-            -cf "$TMPDIR/source.zstd" .
-          mv "$TMPDIR/source.zstd" "$out"
-        '';
-      }
-    )
+    if lib.hasAttr "rev" args then
+      fetchFromGitiles (
+        removeAttrs args [ "recompress" ]
+        // lib.optionalAttrs args.recompress or false {
+          name = "source.tar.zstd";
+          downloadToTemp = false;
+          passthru.unpack = true;
+          nativeBuildInputs = [ zstd ];
+          postFetch = ''
+            tar \
+              --use-compress-program="zstd -T$NIX_BUILD_CORES" \
+              --sort=name \
+              --mtime="1970-01-01" \
+              --owner=root --group=root \
+              --numeric-owner --mode=go=rX,u+rw,a-s \
+              --remove-files \
+              --directory="$out" \
+              -cf "$TMPDIR/source.zstd" .
+            mv "$TMPDIR/source.zstd" "$out"
+          '';
+        }
+      )
+    else
+      fetchzip args
   ) upstream-info.DEPS;
 
   unpackPhaseSnippet = lib.concatStrings (
