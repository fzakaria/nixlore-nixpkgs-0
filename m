From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] afflib: use fuse3
Date: Mon, 08 Sep 2025 06:59:35 +0000
Message-ID: <441130.patch.be80c76f6997@nixpkgs.nixlore.dev>
In-Reply-To: <441130@nixpkgs.nixlore.dev>
References: <441130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441130/commits/be80c76f699714f3e8dd80bf197fa1a98ab24dd5
X-GitHub-Login: r-ryantm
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
