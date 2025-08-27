From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/69] libopenraw: fix the (missing `boost` dependency)
Date: Wed, 27 Aug 2025 03:56:15 +0000
Message-ID: <437376.patch.4212d5f497dd@nixpkgs.nixlore.dev>
In-Reply-To: <437376@nixpkgs.nixlore.dev>
References: <437376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437376/commits/4212d5f497dd9b9b1f94f9f6c71c31a80bf3c209
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the build fails on `master` as
https://hydra.nixos.org/build/305803536:

    checking for Boost headers version >= 1.60.0... no
    configure: error: cannot find Boost headers version >= 1.60.0

Auto-detection fails as `boost` detector iterates over a set of
pre-defined `boost` header locations like `/usr/include`.

Let's fix it by providing an explicit path.
---
 pkgs/by-name/li/libopenraw/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libopenraw/package.nix b/pkgs/by-name/li/libopenraw/package.nix
index bbf1bf94ef5a..5bf344a7f43b 100644
--- a/pkgs/by-name/li/libopenraw/package.nix
+++ b/pkgs/by-name/li/libopenraw/package.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation rec {
       -e "s,GDK_PIXBUF_DIR=.*,GDK_PIXBUF_DIR=$out/lib/gdk-pixbuf-2.0/2.10.0/loaders,"
   '';
 
+  configureFlags = [
+    "--with-boost=${lib.getDev boost}"
+  ];
+
   meta = with lib; {
     description = "RAW camerafile decoding library";
     homepage = "https://libopenraw.freedesktop.org";
