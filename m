From: "Kexuan Yang" <kexuan.yang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noctalia: add gsettings-desktop-schemas to XDG_DATA_DIRS
Date: Fri, 02 Oct 2026 14:41:10 +0000
Message-ID: <569471.patch.c038ce8cd0a8@nixpkgs.nixlore.dev>
In-Reply-To: <569471@nixpkgs.nixlore.dev>
References: <569471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569471/commits/c038ce8cd0a84acafb5ffe8d36b666954e46b558
X-GitHub-Login: yangkx1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noctalia resolves the icon theme for tray items and the launcher through
the org.gnome.desktop.interface GSettings schema, and writes color-scheme
there on light/dark switches. glib does not ship that schema, and on NixOS
without GNOME it is not on the session's XDG_DATA_DIRS, so the lookup fails
with "No schemas installed": tray icons fall back to hicolor's generic glyph
and GTK4/libadwaita apps stop following noctalia's mode.

Upstream's own flake package already wraps this (noctalia-dev/noctalia#4061).
Use --suffix, like PATH, so a schema directory already on the user's
XDG_DATA_DIRS still wins and programs launched from noctalia are unaffected.

Signed-off-by: Kexuan Yang <kexuan.yang@gmail.com>
---
 pkgs/by-name/no/noctalia/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index 61b258f64cdf..0a81d5a435a0 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -50,6 +50,7 @@
 
   # runtime
   gitMinimal,
+  gsettings-desktop-schemas,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -125,10 +126,12 @@ stdenv.mkDerivation (finalAttrs: {
       --zsh <($out/bin/noctalia completions zsh)
   '';
 
-  # plugins are installed by cloning their repos
+  # plugins are installed by cloning their repos; the icon theme is read and
+  # color-scheme written through the org.gnome.desktop.interface GSettings schema
   postFixup = ''
     wrapProgram $out/bin/noctalia \
-      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]}
+      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]} \
+      --suffix XDG_DATA_DIRS : ${glib.getSchemaDataDirPath gsettings-desktop-schemas}
   '';
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
