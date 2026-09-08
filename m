From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] knot-dns: drop sphinx input
Date: Tue, 08 Sep 2026 14:51:07 +0000
Message-ID: <561294.patch.4b37deafa9fe@nixpkgs.nixlore.dev>
In-Reply-To: <561294@nixpkgs.nixlore.dev>
References: <561294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561294/commits/4b37deafa9fe0d998974c82b4b6897f3b2af313a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem needed anymore
(for man pages and we don't build full docs)
I haven't investigated since when it's not needed;
it's been there for two years now (0ea1446704b7).
---
 pkgs/by-name/kn/knot-dns/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/kn/knot-dns/package.nix b/pkgs/by-name/kn/knot-dns/package.nix
index 3509434029c0..9fcbc6c4f504 100644
--- a/pkgs/by-name/kn/knot-dns/package.nix
+++ b/pkgs/by-name/kn/knot-dns/package.nix
@@ -23,7 +23,6 @@
   xdp-tools,
   fstrm,
   protobufc,
-  sphinx,
   autoreconfHook,
   tzdata,
   nixosTests,
@@ -63,12 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./runtime-deps.patch
   ];
 
-  # FIXME: sphinx is needed for now to get man-pages
   nativeBuildInputs = [
     pkg-config
     protobufc # dnstap support
     autoreconfHook
-    sphinx
     tzdata # tests/contrib/test_time
   ];
   buildInputs = [
