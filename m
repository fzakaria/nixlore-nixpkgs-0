From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdk-pixbuf-cache-builder: fix darwin .dylib handling
Date: Mon, 07 Sep 2026 16:16:03 +0000
Message-ID: <560931.patch.7b25a60b7216@nixpkgs.nixlore.dev>
In-Reply-To: <560931@nixpkgs.nixlore.dev>
References: <560931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560931/commits/7b25a60b721641811d1c0f6d762883b031ca1bcc
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin gdk-pixbuf only scans .so modules, but some loaders ship
as .dylib. Query explicit paths and set DYLD_LIBRARY_PATH so both
suffixes work.
---
 pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix b/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
index 6ad349d664dc..89013abe52d7 100644
--- a/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
+++ b/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
@@ -32,8 +32,20 @@ runCommand "gdk-pixbuf-loaders.cache"
           echo "Error: gdkPixbufCacheBuilder: Passed package “''${package}” does not contain GdkPixbuf loaders in “${gdk-pixbuf.moduleDir}”." 1>&2
           exit 1
         fi
-        GDK_PIXBUF_MODULEDIR="$module_dir" \
-          ${stdenv.hostPlatform.emulator buildPackages} ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders
+        if [[ "${lib.boolToString stdenv.hostPlatform.isDarwin}" == true ]]; then
+          # gdk-pixbuf's Darwin scanner only considers .so modules, while
+          # some third-party loaders are shipped as .dylib. Query explicit
+          # module paths so both suffixes work.
+          loaders=()
+          for loader in "$module_dir"/loaders/*.so "$module_dir"/loaders/*.dylib "$module_dir"/*.so "$module_dir"/*.dylib; do
+            [[ -f "$loader" ]] && loaders+=("$loader")
+          done
+          DYLD_LIBRARY_PATH=${lib.makeLibraryPath loaderPackages} \
+            ${stdenv.hostPlatform.emulator buildPackages} ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders "''${loaders[@]}"
+        else
+          GDK_PIXBUF_MODULEDIR="$module_dir" \
+            ${stdenv.hostPlatform.emulator buildPackages} ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders
+        fi
       done
     ) > "$out"
   ''
