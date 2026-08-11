From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.fio: fixup static build
Date: Tue, 11 Aug 2026 05:57:45 +0000
Message-ID: <551361.patch.de580f082973@nixpkgs.nixlore.dev>
In-Reply-To: <551361@nixpkgs.nixlore.dev>
References: <551361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551361/commits/de580f08297332a554821fce5b65c909b2e269f4
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the static builds for fio which triggers a duplicate
definition of `struct prctl_mm_map` when compiled with musl.

This was fixed upstream in <https://github.com/axboe/fio/pull/2097>
---
 pkgs/by-name/fi/fio/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fi/fio/package.nix b/pkgs/by-name/fi/fio/package.nix
index 162176add36b..0756eee8929e 100644
--- a/pkgs/by-name/fi/fio/package.nix
+++ b/pkgs/by-name/fi/fio/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   makeWrapper,
   libaio,
   pkg-config,
@@ -33,6 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) libaio
   ++ lib.optional withLibnbd libnbd;
 
+  patches = [
+    # https://github.com/axboe/fio/pull/2097
+    (fetchpatch2 {
+      url = "https://github.com/axboe/fio/commit/a84eece62edd46c1f4c8047f1052ac6181fc8b3e.patch?full_index=1";
+      hash = "sha256-ik/PMlNEJa2mIOIWn4utSNfLG/iV7sjN+XmyOkEX83Q=";
+    })
+  ];
+
   # ./configure does not support autoconf-style --build=/--host=.
   # We use $CC instead.
   configurePlatforms = [ ];
