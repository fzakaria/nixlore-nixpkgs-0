From: "SkyNixty" <upenieksraivis1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tty-clock: use tagged v2.4 release instead of patches
Date: Mon, 21 Sep 2026 15:31:50 +0000
Message-ID: <565586.patch.fdfa481a982b@nixpkgs.nixlore.dev>
In-Reply-To: <565586@nixpkgs.nixlore.dev>
References: <565586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565586/commits/fdfa481a982b4e8bebc7bff96a275b15d8f34352
X-GitHub-Login: SkyNixty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SkyNixty's fork tags v2.4 at the commit that includes the ncurses-6.3 fix directly, so the patch previously applied on top is no longer needed.
---
 pkgs/by-name/tt/tty-clock/package.nix | 21 ++++++---------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/tt/tty-clock/package.nix b/pkgs/by-name/tt/tty-clock/package.nix
index 10c71e9bcca8..e6774e95790a 100644
--- a/pkgs/by-name/tt/tty-clock/package.nix
+++ b/pkgs/by-name/tt/tty-clock/package.nix
@@ -2,32 +2,23 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   ncurses,
   pkg-config,
 }:
 
 stdenv.mkDerivation {
   pname = "tty-clock";
-  version = "2.3-unstable-2021-04-07";
+  version = "2.4";
 
   src = fetchFromGitHub {
-    owner = "xorg62";
+    owner = "SkyNixty";
     repo = "tty-clock";
-    # Use unreleased version to pull in fix for ncurses-6.3
-    rev = "9e00c32098524c30dac4dab701f7e33f8bc7c880";
-    sha256 = "14jrzz06jr29887bxgad1x6kd26c2fnqrc26864wqm3838fpcqw0";
+    # Use SkyNixty's fork as its more up to date
+    rev = "v2.4";
+    hash = "sha256-lh5pMHQDFZhp6krdwubgXk8v+XmLZSR8Rn0EhU6WjIc";
   };
 
-  patches = [
-    # Pull upstream patch pending inclusion fir more ncurses-6.3 fixes:
-    #  https://github.com/xorg62/tty-clock/pull/100
-    (fetchpatch {
-      name = "ncurses-6.2.patch";
-      url = "https://github.com/xorg62/tty-clock/commit/4cfd73080da1964557484da620c401745d73881c.patch";
-      sha256 = "13pj1v6yrfc4vynsa746974kixfxxsy2jzzpl73c8bp7msr9d3md";
-    })
-  ];
+  patches = [ ];
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ ncurses ];
