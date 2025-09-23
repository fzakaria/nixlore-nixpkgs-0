From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/99] afflib: use fuse3
Date: Tue, 23 Sep 2025 10:23:00 +0000
Message-ID: <445493.patch.2b0fdf4e995f@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/2b0fdf4e995fa9a22e665a3414a3a78c29410388
X-GitHub-Login: edejong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/afflib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/af/afflib/package.nix b/pkgs/by-name/af/afflib/package.nix
index ce56138d053c..84229d987a1b 100644
--- a/pkgs/by-name/af/afflib/package.nix
+++ b/pkgs/by-name/af/afflib/package.nix
@@ -5,7 +5,7 @@
   zlib,
   curl,
   expat,
-  fuse,
+  fuse3,
   openssl,
   autoreconfHook,
   python3,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     openssl
     python3
   ]
-  ++ lib.optionals (with stdenv; isLinux || isDarwin) [ fuse ]
+  ++ lib.optionals (with stdenv; isLinux || isDarwin) [ fuse3 ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   meta = {
