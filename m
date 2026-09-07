From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gdk-pixbuf-cache-builder: fix darwin .dylib handling
Date: Mon, 07 Sep 2026 16:17:32 +0000
Message-ID: <560932.patch.ec5e0adfcd6b@nixpkgs.nixlore.dev>
In-Reply-To: <560932@nixpkgs.nixlore.dev>
References: <560932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560932/commits/ec5e0adfcd6b1e431e12233ea2569ec75b11e25f
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin's scanner misses .dylib loaders, so query each discovered .so/.dylib explicitly and keep GDK_PIXBUF_MODULEDIR scoped to each package. Let Mach-O dependencies resolve from their absolute Nix store install names; do not set a global DYLD_LIBRARY_PATH during cache generation.

Assisted-by: Codex (gpt-6-luna)
---
 .../gnome/gdk-pixbuf-cache-builder.nix         | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix b/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
index 6ad349d664dc..08aa4099e956 100644
--- a/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
+++ b/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
@@ -16,6 +16,7 @@ let
     gdk-pixbuf
   ]
   ++ extraLoaders;
+  darwinLoaderArgs = lib.optionalString stdenv.hostPlatform.isDarwin (" \"" + "$" + "{loaders[@]}\"");
 in
 
 # Generate the cache file by running gdk-pixbuf-query-loaders for each
@@ -32,8 +33,21 @@ runCommand "gdk-pixbuf-loaders.cache"
           echo "Error: gdkPixbufCacheBuilder: Passed package “''${package}” does not contain GdkPixbuf loaders in “${gdk-pixbuf.moduleDir}”." 1>&2
           exit 1
         fi
-        GDK_PIXBUF_MODULEDIR="$module_dir" \
-          ${stdenv.hostPlatform.emulator buildPackages} ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders
+        ${
+          lib.optionalString stdenv.hostPlatform.isDarwin (
+            ''
+              # gdk-pixbuf's Darwin scanner only considers .so modules, while
+              # some third-party loaders are shipped as .dylib. Query explicit
+              # module paths so both suffixes work.
+              loaders=()
+              for loader in "$module_dir"/loaders/*.so "$module_dir"/loaders/*.dylib "$module_dir"/*.so "$module_dir"/*.dylib; do
+                [[ -f "$loader" ]] && loaders+=("$loader")
+              done
+            ''
+            + "        "
+          )
+        }GDK_PIXBUF_MODULEDIR="$module_dir" \
+          ${stdenv.hostPlatform.emulator buildPackages} ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders${darwinLoaderArgs}
       done
     ) > "$out"
   ''
