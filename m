From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd-touch-screen-gui: fix version, modernize
Date: Sat, 26 Sep 2026 23:55:54 +0000
Message-ID: <567283.patch.9381ad1f2eb3@nixpkgs.nixlore.dev>
In-Reply-To: <567283@nixpkgs.nixlore.dev>
References: <567283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567283/commits/9381ad1f2eb3edecb592361bb153a6720c14c625
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-touch-screen-gui/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix b/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix
index 5a0e84f21455..df84ae034d2d 100644
--- a/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix
+++ b/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix
@@ -18,13 +18,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpd-touch-screen-gui";
-  version = "unstable-2022-12-30";
+  version = "0-unstable-2022-12-30";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "muesli4";
     repo = "mpd-touch-screen-gui";
     rev = "156eaebede89da2b83a98d8f9dfa46af12282fb4";
-    sha256 = "sha256-vr/St4BghrndjUQ0nZI/uJq+F/MjEj6ulc4DYwQ/pgU=";
+    hash = "sha256-vr/St4BghrndjUQ0nZI/uJq+F/MjEj6ulc4DYwQ/pgU=";
   };
   patches = [
     # Fixes build with gcc15. See: https://github.com/muesli4/mpd-touch-screen-gui/pull/15
