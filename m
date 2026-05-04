From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpd-touch-screen-gui: fix build with gcc15
Date: Mon, 04 May 2026 21:37:02 +0000
Message-ID: <516647.patch.30560595b9e9@nixpkgs.nixlore.dev>
In-Reply-To: <516647@nixpkgs.nixlore.dev>
References: <516647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516647/commits/30560595b9e95e673f77633806d844c633dcacf5
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Doron Behar <doron.behar@gmail.com>
---
 pkgs/by-name/mp/mpd-touch-screen-gui/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix b/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix
index 174a16c81602..b921ddd91ac3 100644
--- a/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix
+++ b/pkgs/by-name/mp/mpd-touch-screen-gui/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   autoreconfHook,
   SDL2,
@@ -25,6 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "156eaebede89da2b83a98d8f9dfa46af12282fb4";
     sha256 = "sha256-vr/St4BghrndjUQ0nZI/uJq+F/MjEj6ulc4DYwQ/pgU=";
   };
+  patches = [
+    # Fixes build with gcc15. See: https://github.com/muesli4/mpd-touch-screen-gui/pull/15
+    (fetchpatch {
+      url = "https://github.com/muesli4/mpd-touch-screen-gui/pull/15/commits/ecbe6fe2d7e30b81584e1f15e3003e0dba013f24.patch";
+      hash = "sha256-p4TywZl7SQrMsKGEZgcctTY5DgnIWddQSFadVpyCbTU=";
+    })
+  ];
 
   nativeBuildInputs = [
     pkg-config
