From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wv2: fix build on darwin
Date: Sat, 25 Oct 2025 12:11:35 +0000
Message-ID: <455520.patch.761d6a8f08a9@nixpkgs.nixlore.dev>
In-Reply-To: <455520@nixpkgs.nixlore.dev>
References: <455520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455520/commits/761d6a8f08a9c8757fdf9b70987406849dd49a4a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sizhe Zhao <prc.zhao@outlook.com>
---
 pkgs/by-name/wv/wv2/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wv/wv2/package.nix b/pkgs/by-name/wv/wv2/package.nix
index 2fa145158f29..5fabc08f05d0 100644
--- a/pkgs/by-name/wv/wv2/package.nix
+++ b/pkgs/by-name/wv/wv2/package.nix
@@ -7,6 +7,7 @@
   libgsf,
   glib,
   libxml2,
+  libiconvReal,
 }:
 
 stdenv.mkDerivation rec {
@@ -39,7 +40,8 @@ stdenv.mkDerivation rec {
     libgsf
     glib
     libxml2
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin libiconvReal;
 
   env.NIX_CFLAGS_COMPILE = "-I${libxml2.dev}/include/libxml2";
 
