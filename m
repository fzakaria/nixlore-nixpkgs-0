From: "Jon Bergerandi" <jonbergerandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-full: fix wayland support without a GUI
Date: Thu, 08 Oct 2026 21:40:10 +0000
Message-ID: <571887.patch.d74d1bddbeca@nixpkgs.nixlore.dev>
In-Reply-To: <571887@nixpkgs.nixlore.dev>
References: <571887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571887/commits/d74d1bddbecae30894565f2dc5201cddfc654e12
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With guiSupport = "no" and waylandSupport = true, configure reported
"checking for wayland... no" and vim was built with -wayland
-wayland_clipboard: libwayland-client only reached the build through
GTK's propagated inputs. Add wayland to buildInputs when waylandSupport
is set.

Also pass --with-wayland/--without-wayland instead of --enable-wayland,
which configure does not recognize, so waylandSupport = false really
disables it.
---
 pkgs/applications/editors/vim/full.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index 83f68e1946a2..df4e1bafe83d 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -26,6 +26,7 @@
   libxmu,
   libsodium,
   libice,
+  wayland,
   wayland-scanner,
   vimPlugins,
   makeWrapper,
@@ -124,7 +125,7 @@ stdenv.mkDerivation {
     "--disable-nextaf_check"
     "--disable-carbon_check"
     "--disable-gtktest"
-    (lib.strings.enableFeature waylandSupport "wayland")
+    (lib.strings.withFeature waylandSupport "wayland")
   ]
   ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "vim_cv_toupper_broken=no"
@@ -191,6 +192,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional (guiSupport == "gtk2") gtk2-x11
   ++ lib.optional (guiSupport == "gtk3") gtk3-x11
+  ++ lib.optional waylandSupport wayland
   ++ lib.optional luaSupport lua
   ++ lib.optional pythonSupport python3
   ++ lib.optional tclSupport tcl
