From: "zhjie" <smthzhj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.ghostel: fix Darwin build
Date: Sun, 21 Jun 2026 05:03:01 +0000
Message-ID: <533825.patch.24e2313b3096@nixpkgs.nixlore.dev>
In-Reply-To: <533825@nixpkgs.nixlore.dev>
References: <533825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533825/commits/24e2313b30966313856510c616cff3e7933f2049
X-GitHub-Login: zhjie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/ghostel/package.nix        | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index cbb23ee3e9ff..a749de7b5c6e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -48,8 +48,22 @@ let
     zigBuildFlags = finalAttrs.zigCheckFlags;
 
     postConfigure = ''
-      cp -rLT ${finalAttrs.deps} "$ZIG_GLOBAL_CACHE_DIR/p"
-      chmod -R u+w "$ZIG_GLOBAL_CACHE_DIR/p"
+        cp -rLT ${finalAttrs.deps} "$ZIG_GLOBAL_CACHE_DIR/p"
+        chmod -R u+w "$ZIG_GLOBAL_CACHE_DIR/p"
+
+        # Ghostel only consumes Ghostty's libghostty-vt module.  Ghostty's build
+        # still eagerly initializes disabled benchmark artifacts, which probes the
+        # native Darwin SDK and fails in the Nix sandbox with DarwinSdkNotFound.
+        substituteInPlace "$ZIG_GLOBAL_CACHE_DIR"/p/ghostty-*/build.zig \
+          --replace-fail '    const bench = try buildpkg.GhosttyBench.init(b, &deps);' '    if (config.emit_bench) {
+          const bench = try buildpkg.GhosttyBench.init(b, &deps);' \
+          --replace-fail '    if (config.emit_bench) bench.install();' '        bench.install();
+      }'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace build.zig \
+        --replace-fail '.macos => "../ghostel-module.dylib",' \
+                       '.macos => "lib/ghostel-module.dylib",'
     '';
   });
 
