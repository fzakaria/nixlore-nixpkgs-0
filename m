From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-full: fix darwin build by defaulting to GTK3
Date: Wed, 21 Oct 2026 07:49:12 +0000
Message-ID: <576728.patch.a301cf532912@nixpkgs.nixlore.dev>
In-Reply-To: <576728@nixpkgs.nixlore.dev>
References: <576728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576728/commits/a301cf532912360ac85502fbcd643ffabf9c1326
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default GTK2 build on Darwin fails in image.c because struct Gui
has no scale member with Vim 9.2.1164 and the image feature enabled.
The same failure is reported in https://github.com/vim/vim/issues/21459.

Remove the Darwin-specific GTK2 default introduced by
https://github.com/NixOS/nixpkgs/pull/82097. GTK3 X11 support on Darwin
was restored by https://github.com/NixOS/nixpkgs/pull/132239.

Make wrapGAppsHook3 use gtk3-x11 as well. Its ordinary gtk3 dependency
uses Quartz on Darwin and otherwise takes precedence over the X11
headers, causing a missing gdk/gdkx.h error.

Tested the aarch64-darwin build and GTK3 GUI under Xvfb, including the
file chooser, find/replace dialog, and Lua, Python and Ruby interpreters.
The x86_64-linux derivations are unchanged.

Assisted-by: Amp (GPT-6.1-Sol)
---
 pkgs/applications/editors/vim/full.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index 596233affc65..d14ecf7ea037 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -34,7 +34,7 @@
 
   features ? "huge", # One of tiny, small, normal, big or huge
   wrapPythonDrv ? false,
-  guiSupport ? config.vim.gui or (if stdenv.hostPlatform.isDarwin then "gtk2" else "gtk3"),
+  guiSupport ? config.vim.gui or "gtk3",
   waylandSupport ? !stdenv.hostPlatform.isDarwin,
   luaSupport ? config.vim.lua or true,
   perlSupport ? config.vim.perl or false, # Perl interpreter
@@ -171,7 +171,7 @@ stdenv.mkDerivation {
   ++ lib.optional wrapPythonDrv makeWrapper
   ++ lib.optional nlsSupport gettext
   ++ lib.optional perlSupport perl
-  ++ lib.optional (guiSupport == "gtk3") wrapGAppsHook3
+  ++ lib.optional (guiSupport == "gtk3") (wrapGAppsHook3.override { gtk3 = gtk3-x11; })
   ++ lib.optional waylandSupport wayland-scanner;
 
   buildInputs = [
