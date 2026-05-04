From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpd-touch-screen-gui: use substituteInPlace with --replace-fail for patch
Date: Mon, 04 May 2026 21:37:01 +0000
Message-ID: <516647.patch.85356ccf966b@nixpkgs.nixlore.dev>
In-Reply-To: <516647@nixpkgs.nixlore.dev>
References: <516647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516647/commits/85356ccf966b67fd6fc509d481a7f4ddcb08187d
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-touch-screen-gui/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix b/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix
index 6777331a99e5..174a16c81602 100644
--- a/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix
+++ b/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix
@@ -32,7 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    sed -i s#/usr/share/fonts/TTF#${dejavu_fonts}/share/fonts/truetype#g data/program.conf
+    substituteInPlace data/program.conf \
+      --replace-fail /usr/share/fonts/TTF ${dejavu_fonts}/share/fonts/truetype
   '';
 
   buildInputs = [
