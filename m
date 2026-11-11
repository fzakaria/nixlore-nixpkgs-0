From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xcpc: fix startup crash
Date: Wed, 11 Nov 2026 14:49:12 +0000
Message-ID: <586758.patch.43a29724cd32@nixpkgs.nixlore.dev>
In-Reply-To: <586758@nixpkgs.nixlore.dev>
References: <586758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586758/commits/43a29724cd328bee505c6b622ca7ad4a5e948c9e
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xcpc loads `$out/share/pixmaps/xcpc.png` at startup, but `postInstall` moved the icon away and deleted the directory, so the emulator aborts with `gdk_pixbuf_new_from_file() has failed`.

Keep the icon in `share/pixmaps` as well as in the hicolor theme.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/xc/xcpc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcpc/package.nix b/pkgs/by-name/xc/xcpc/package.nix
index c0708872f15c..4a1dd94e5e70 100644
--- a/pkgs/by-name/xc/xcpc/package.nix
+++ b/pkgs/by-name/xc/xcpc/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     install -D $out/share/pixmaps/xcpc.png -t $out/share/icons/hicolor/64x64/apps
-    rm -r $out/share/pixmaps
     substituteInPlace $out/share/applications/xcpc.desktop --replace-fail \
       "$out/bin/" ""
     substituteInPlace $out/share/applications/xcpc.desktop --replace-fail \
