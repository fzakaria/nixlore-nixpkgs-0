From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] budgie-media-player-applet: Switch to libpeas-2
Date: Sun, 02 Nov 2025 20:06:00 +0000
Message-ID: <457894.patch.52726692583d@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/52726692583dcec254fc6a41f95fe6dc08c3ad2d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/libpeas/-/issues/58.
---
 pkgs/by-name/bu/budgie-media-player-applet/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bu/budgie-media-player-applet/package.nix b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
index b0228b8c9ae4..9e2f0419ae0c 100644
--- a/pkgs/by-name/bu/budgie-media-player-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace meson.build --replace-fail "/usr" "$out"
+
+    # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749
+    substituteInPlace budgie-media-player-applet.plugin.in \
+      --replace-fail "Loader=@PYTHON@" "Loader=python"
   '';
 
   postFixup = ''
