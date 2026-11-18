From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] widelands: drop redundant Linux postInstall XDG copies
Date: Wed, 18 Nov 2026 23:24:36 +0000
Message-ID: <590150.patch.f69ae1f09feb@nixpkgs.nixlore.dev>
In-Reply-To: <590150@nixpkgs.nixlore.dev>
References: <590150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590150/commits/f69ae1f09febdece828e7ddcd1cc5fb9ede23614
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On non-Apple Unix platforms, `xdg/CMakeLists.txt` (added in
https://github.com/widelands/widelands/commit/9d51a3742849a28887eaec46c72954624593579a)
already installs:

  share/applications/org.widelands.Widelands.desktop
  share/icons/hicolor/<size>x<size>/apps/org.widelands.Widelands.png
  share/man/man6/widelands.6
  share/metainfo/org.widelands.Widelands.metainfo.xml

`postInstall` was overwriting the `.desktop` file and manpage, and
installing duplicate icons at
`share/icons/hicolor/<size>x<size>/org.widelands.Widelands.png` without
the `apps/` subdirectory required by the Icon Theme Specification
(https://specifications.freedesktop.org/icon-theme/latest/#directory_layout).

Restrict `postInstall` to Darwin, where `xdg/CMakeLists.txt` is skipped
and `widelands.6` still needs `installManPage`.

Assisted-by: Google Antigravity (Gemini 4 Carbon)
---
 pkgs/by-name/wi/widelands/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index a567c636b01c..bed5782dbf68 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -89,17 +89,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux libxext;
 
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm444 -t $out/share/applications ../xdg/org.widelands.Widelands.desktop
-
-      for s in 16 32 48 64 128; do
-        install -Dm444 ../data/images/logos/wl-ico-''${s}.png $out/share/icons/hicolor/''${s}x''${s}/org.widelands.Widelands.png
-      done
-    ''
-    + ''
-      installManPage ../xdg/widelands.6
-    '';
+  # xdg/CMakeLists.txt is only added on non-Apple Unix platforms.
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    installManPage ../xdg/widelands.6
+  '';
 
   meta = {
     description = "RTS with multiple-goods economy";
