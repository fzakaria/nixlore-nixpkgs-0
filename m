From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust2: Drop unneeded `vim` build input
Date: Sun, 04 Oct 2026 23:12:43 +0000
Message-ID: <570311.patch.4c07fc4ef7ea@nixpkgs.nixlore.dev>
In-Reply-To: <570311@nixpkgs.nixlore.dev>
References: <570311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570311/commits/4c07fc4ef7ea1ef09821b84048096ece32191869
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT `vim` has never been necessary to build `faust2`.

Even going back to the year 2015, while `vim` was added in
cec8303926256796788b2eade9c4688f409ccfec, there was no rationale in the
related PR (#11096), and a cursory look at the closest tag on GitHub
(v2-0-a49) shows this was the same as currently: vim *is* listed as a
“`Build-Depends`” in the Debian packaging, but there's no traces of it
being actually required.

In any case, building today in 2026 the derivation without the `vim`
input results in the same contents.

This was highlighted in a system where `vim` had been removed *with
~~prejudice~~ `throw`* from ever being relied on, for security
purposes.
---
 pkgs/by-name/fa/faust2/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
index 59d1aa91d4c5..21fb57d5ec7a 100644
--- a/pkgs/by-name/fa/faust2/package.nix
+++ b/pkgs/by-name/fa/faust2/package.nix
@@ -16,7 +16,6 @@
   libtool,
   libxml2,
   p11-kit,
-  vim,
   which,
   ncurses,
   fetchpatch,
@@ -61,7 +60,6 @@ let
         pkg-config
         cmake
         libtool
-        vim
         which
       ];
       buildInputs = [
