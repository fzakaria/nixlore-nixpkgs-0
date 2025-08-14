From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awesome: remove git from buildInputs
Date: Thu, 14 Aug 2025 23:02:48 +0000
Message-ID: <433821.patch.0a3776a43807@nixpkgs.nixlore.dev>
In-Reply-To: <433821@nixpkgs.nixlore.dev>
References: <433821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433821/commits/0a3776a4380790622f98e5b8ca064d47e3c9896a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not completely clear why cmake asks for it (even from looking at
upstream's `CMakeLists.txt`). Its absence definitely doesn't fail the
build, and probably if it should be added, it should be added to
`nativeBuildInputs`.
---
 pkgs/applications/window-managers/awesome/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index b7be83f5d33c..83d716b19423 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -21,7 +21,6 @@
   which,
   dbus,
   net-tools,
-  git,
   doxygen,
   xmlto,
   docbook_xml_dtd_45,
@@ -99,7 +98,6 @@ stdenv.mkDerivation rec {
     librsvg
     dbus
     gdk-pixbuf
-    git
     luaEnv
     libpthreadstubs
     libstartup_notification
