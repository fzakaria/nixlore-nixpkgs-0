From: "zhjie" <smthzhj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.ghostel: fix Darwin build
Date: Sat, 20 Jun 2026 10:59:58 +0000
Message-ID: <533581.patch.df0f2f2f1065@nixpkgs.nixlore.dev>
In-Reply-To: <533581@nixpkgs.nixlore.dev>
References: <533581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533581/commits/df0f2f2f1065dfbb9e119e8b885f58364705db2e
X-GitHub-Login: zhjie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/ghostel/package.nix             | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index cbb23ee3e9ff..6c7471c920cd 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -48,8 +48,17 @@ let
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
     '';
   });
 
