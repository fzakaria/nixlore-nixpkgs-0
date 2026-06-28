From: "Ole Strohm" <ole@strohm.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giph: fix missing ffmpeg format
Date: Sun, 28 Jun 2026 12:03:42 +0000
Message-ID: <536274.patch.f37f046419c3@nixpkgs.nixlore.dev>
In-Reply-To: <536274@nixpkgs.nixlore.dev>
References: <536274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536274/commits/f37f046419c3b410fa3893cba075922953c33b05
X-GitHub-Login: OleStrohm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giph requires the xcb format to grab X11 input, but the default ffmpeg
package doesn't have that enabled, and so the program fails to record
anything. Switching it to ffmpeg-full enables the program to record the
screen and makes it work again
---
 pkgs/by-name/gi/giph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/giph/package.nix b/pkgs/by-name/gi/giph/package.nix
index f1fba37b2cb2..0be11bef8b16 100644
--- a/pkgs/by-name/gi/giph/package.nix
+++ b/pkgs/by-name/gi/giph/package.nix
@@ -2,7 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitHub,
-  ffmpeg,
+  ffmpeg-full,
   xdotool,
   slop,
   libnotify,
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation rec {
     wrapProgram $out/bin/giph \
       --prefix PATH : ${
         lib.makeBinPath [
-          ffmpeg
+          ffmpeg-full
           xdotool
           libnotify
           slop
