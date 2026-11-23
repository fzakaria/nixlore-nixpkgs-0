From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xorg-server: drop propagated libxfont_1 input
Date: Mon, 23 Nov 2026 14:10:32 +0000
Message-ID: <592142.patch.2477848a7978@nixpkgs.nixlore.dev>
In-Reply-To: <592142@nixpkgs.nixlore.dev>
References: <592142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592142/commits/2477848a79785c7cd06edd9460405c184985e2f7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the last libxfont_1 releases was in november 2017, and it has long been
unsupported. libxfont_2 has had numerous security releases since then,
and it seems Very Bad that our lixbfont_1 is completely unpatched. it
seems like most dependents have managed to migrate off in the last
decade, so it seems like *long* past time for this one to go.
---
 pkgs/by-name/xo/xorg-server/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index f5731276d101..2716098d017c 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -33,7 +33,6 @@
   libxdmcp,
   libxext,
   libxfixes,
-  libxfont_1,
   libxfont_2,
   libxkbfile,
   libxshmfence,
@@ -140,7 +139,6 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libunwind
     libxext
-    libxfont_1
     libxfont_2
     libxshmfence
     pixman
