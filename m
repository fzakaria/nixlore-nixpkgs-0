From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rshim-user-space: 2.4.4 -> 2.5.7
Date: Tue, 11 Nov 2025 11:43:31 +0000
Message-ID: <460640.patch.a9ef8e562326@nixpkgs.nixlore.dev>
In-Reply-To: <460640@nixpkgs.nixlore.dev>
References: <460640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460640/commits/a9ef8e562326467e361ddb50007089c40417738c
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/rs/rshim-user-space/package.nix | 23 +++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
index 5422e9ce5068..7f83843ff003 100644
--- a/pkgs/by-name/rs/rshim-user-space/package.nix
+++ b/pkgs/by-name/rs/rshim-user-space/package.nix
@@ -4,6 +4,7 @@
   bashNonInteractive,
   coreutils,
   fetchFromGitHub,
+  fetchpatch2,
   fuse,
   gawk,
   gnugrep,
@@ -16,22 +17,32 @@
   procps,
   pv,
   stdenv,
-  which,
+  systemd,
   util-linux,
+  which,
   withBfbInstall ? true,
 }:
 
 stdenv.mkDerivation rec {
   pname = "rshim-user-space";
-  version = "2.4.4";
+  version = "2.5.7";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
     repo = "rshim-user-space";
     rev = "rshim-${version}";
-    hash = "sha256-w2+1tUDWYmgDC0ycWGdtVfdbkZCmtvwXm47qK5PCCfg=";
+    hash = "sha256-dXrReU6Wx8t6ObrrF3MeUWdFBSfn6tyQqQdGBAZsvDg=";
   };
 
+  # came up shortly after 2.5.7 release, remove with next update
+  patches = [
+    (fetchpatch2 {
+      name = "rshim-fix-bfb-install.patch";
+      url = "https://github.com/Mellanox/rshim-user-space/commit/0b2b17eeb04d80b7efb20aa2a9dc24759680aaea.patch";
+      hash = "sha256-JqnCGWM6Wjg+WFQhqHv6h4VbawyCf75L4wfd7L+n7po=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoconf
     automake
@@ -40,9 +51,10 @@ stdenv.mkDerivation rec {
   ++ lib.optionals withBfbInstall [ makeBinaryWrapper ];
 
   buildInputs = [
-    pciutils
-    libusb1
     fuse
+    libusb1
+    pciutils
+    systemd
   ];
 
   prePatch = ''
@@ -73,6 +85,7 @@ stdenv.mkDerivation rec {
           pciutils
           procps
           pv
+          systemd
           util-linux
           which
         ]
