From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] alsa-tools: drop tools relying on gtk2
Date: Tue, 02 Dec 2025 23:37:27 +0000
Message-ID: <467307.patch.8145b2e0eda9@nixpkgs.nixlore.dev>
In-Reply-To: <467307@nixpkgs.nixlore.dev>
References: <467307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467307/commits/8145b2e0eda9ca11c31fe4d48778dbd2d9116117
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-tools/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/alsa-tools/package.nix b/pkgs/by-name/al/alsa-tools/package.nix
index 140f8bd4f2ad..8d5c11337336 100644
--- a/pkgs/by-name/al/alsa-tools/package.nix
+++ b/pkgs/by-name/al/alsa-tools/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   alsa-lib,
   fltk_1_3,
-  gtk2,
   gtk3,
   makeWrapper,
   pkg-config,
@@ -28,14 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     fltk_1_3
-    gtk2
     gtk3
     psmisc
   ];
 
   env.TOOLSET = lib.concatStringsSep " " [
     "as10k1"
-    "echomixer"
+    # "echomixer" # Requires gtk2
     "envy24control"
     "hda-verb"
     "hdajackretask"
@@ -48,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     # "qlo10k1" # needs Qt
     "mixartloader"
     "pcxhrloader"
-    "rmedigicontrol"
+    # "rmedigicontrol" # Requires gtk2
     "sb16_csp"
     # "seq" # mysterious configure error
     "sscape_ctl"
