From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] knot-dns: pull tzdata for tests
Date: Tue, 08 Sep 2026 14:51:06 +0000
Message-ID: <561294.patch.477bb7b426bf@nixpkgs.nixlore.dev>
In-Reply-To: <561294@nixpkgs.nixlore.dev>
References: <561294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561294/commits/477bb7b426bf339bb70196209ddd3c5c0793ac53
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wouldn't work in checkInputs; probably because we need its hook.
---
 pkgs/by-name/kn/knot-dns/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/kn/knot-dns/package.nix b/pkgs/by-name/kn/knot-dns/package.nix
index 77244464f0e7..3509434029c0 100644
--- a/pkgs/by-name/kn/knot-dns/package.nix
+++ b/pkgs/by-name/kn/knot-dns/package.nix
@@ -25,6 +25,7 @@
   protobufc,
   sphinx,
   autoreconfHook,
+  tzdata,
   nixosTests,
   knot-resolver_5,
   knot-resolver-manager_6,
@@ -62,17 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
     ./runtime-deps.patch
   ];
 
-  postPatch = ''
-    substituteInPlace tests/contrib/test_time.c \
-      --replace-fail 'test_time_print();' ""
-  '';
-
   # FIXME: sphinx is needed for now to get man-pages
   nativeBuildInputs = [
     pkg-config
     protobufc # dnstap support
     autoreconfHook
     sphinx
+    tzdata # tests/contrib/test_time
   ];
   buildInputs = [
     gnutls
