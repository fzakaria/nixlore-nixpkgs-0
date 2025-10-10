From: "Noa Virellia" <cmiki@amono.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chromium: support fetching non-git resources in chromiumDeps
Date: Fri, 10 Oct 2025 05:34:08 +0000
Message-ID: <450560.patch.56fb0f303598@nixpkgs.nixlore.dev>
In-Reply-To: <450560@nixpkgs.nixlore.dev>
References: <450560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450560/commits/56fb0f3035989ae0bbc83828f78d04504c6e2c44
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix   | 54 +++++++++++--------
 1 file changed, 33 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 8f3f265769f0..f4eb3aaa6ca7 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -5,6 +5,7 @@
   zstd,
   fetchFromGitiles,
   fetchNpmDeps,
+  fetchzip,
   buildPackages,
   pkgsBuildBuild,
   # Channel data:
@@ -16,6 +17,7 @@
   # Native build inputs:
   ninja,
   bashInteractive,
+  p7zip,
   pkg-config,
   python3,
   perl,
@@ -224,27 +226,37 @@ let
 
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
+      fetchzip (
+        args
+        // {
+          # Support crx unpacking
+          # unzip: warning [ublock.zip]:  593 extra bytes at beginning or within zipfile (return 1)
+          nativeBuildInputs = [ p7zip ];
+        }
+      )
   ) upstream-info.DEPS;
 
   unpackPhaseSnippet = lib.concatStrings (
