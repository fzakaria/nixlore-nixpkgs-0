From: "fzdslr-nw" <fzdslr@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-full: fix cross build with wayland support
Date: Thu, 01 Jan 2026 17:40:39 +0000
Message-ID: <475967.patch.7d83e8eb9604@nixpkgs.nixlore.dev>
In-Reply-To: <475967@nixpkgs.nixlore.dev>
References: <475967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475967/commits/7d83e8eb96041590b7c27d1b00f9c479845ec853
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/full.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index ad6697ea3443..752be0d2484c 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -168,7 +168,8 @@ stdenv.mkDerivation {
   ++ lib.optional wrapPythonDrv makeWrapper
   ++ lib.optional nlsSupport gettext
   ++ lib.optional perlSupport perl
-  ++ lib.optional (guiSupport == "gtk3") wrapGAppsHook3;
+  ++ lib.optional (guiSupport == "gtk3") wrapGAppsHook3
+  ++ lib.optional waylandSupport wayland-scanner;
 
   buildInputs = [
     ncurses
@@ -188,7 +189,6 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional (guiSupport == "gtk2") gtk2-x11
   ++ lib.optional (guiSupport == "gtk3") gtk3-x11
-  ++ lib.optional waylandSupport wayland-scanner
   ++ lib.optional luaSupport lua
   ++ lib.optional pythonSupport python3
   ++ lib.optional tclSupport tcl
