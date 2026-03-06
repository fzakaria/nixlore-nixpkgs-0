From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsniff: fix build with gcc15
Date: Fri, 06 Mar 2026 19:51:50 +0000
Message-ID: <497331.patch.e50a46604eec@nixpkgs.nixlore.dev>
In-Reply-To: <497331@nixpkgs.nixlore.dev>
References: <497331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497331/commits/e50a46604eec8b7319c3a11f8efcd4461312b4b4
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsniff/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ds/dsniff/package.nix b/pkgs/by-name/ds/dsniff/package.nix
index 8d935d49f6f2..09e9e286b03b 100644
--- a/pkgs/by-name/ds/dsniff/package.nix
+++ b/pkgs/by-name/ds/dsniff/package.nix
@@ -114,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     NIX_CFLAGS_COMPILE = toString [
       "-I${libtirpc.dev}/include/tirpc"
+      "-std=gnu17"
     ];
   };
   postPatch = ''
