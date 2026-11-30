From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] conky: remove duplicate libxfixes from buildInputs
Date: Mon, 30 Nov 2026 10:36:07 +0000
Message-ID: <595501.patch.a9a8307dc979@nixpkgs.nixlore.dev>
In-Reply-To: <595501@nixpkgs.nixlore.dev>
References: <595501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595501/commits/a9a8307dc9791123dfd6a1db87734cdef3dade29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added both as libxfixes and xorg.libXfixes, when that was still a namespace,
by two different PRs shortly after eachother.
---
 pkgs/by-name/co/conky/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/conky/package.nix b/pkgs/by-name/co/conky/package.nix
index 934aa9659004..d23b2e9611ad 100644
--- a/pkgs/by-name/co/conky/package.nix
+++ b/pkgs/by-name/co/conky/package.nix
@@ -136,7 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional ncursesSupport ncurses
   ++ lib.optionals x11Support [
     freetype
-    libxfixes
     libice
     libx11
     libxext
