From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ghostty: remove built libghostty-vt files
Date: Tue, 27 Oct 2026 17:02:12 +0000
Message-ID: <579717.patch.539f91178021@nixpkgs.nixlore.dev>
In-Reply-To: <579717@nixpkgs.nixlore.dev>
References: <579717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579717/commits/539f911780217ea2a8f694271b68e2e2aae9c7cc
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/579717#issuecomment-6451520553
for more context.

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 pkgs/by-name/gh/ghostty/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 2d1d134e6d8d..70a3fc20e7e7 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -124,6 +124,20 @@ stdenv.mkDerivation (finalAttrs: {
     fontDirectories = [ ];
   };
 
+  # FIXME: Ghostty currently unconditionally builds libghostty-vt,
+  # even though that should really be built as its own package.
+  # Having the libghostty-vt binaries around also bloats our runtime
+  # closure immensely (from ~1 GiB to ~1.8 GiB) since the static library
+  # references glibc.dev, the Zig compiler and the dependency cache.
+  #
+  # The GUI app doesn't need any of this so we just nuke all -vt related
+  # output files for now.
+  postInstall = ''
+    rm -r $out/include/ghostty/{vt.h,vt}
+    rm $out/lib/libghostty-vt.*
+    rm $out/share/pkgconfig/libghostty-vt*.pc
+  '';
+
   /**
     Ghostty really likes all of it's resources to be in the same directory, so link them back after we split them
 
