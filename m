From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tamatool: fixup build after splitting SDL2_image.dev
Date: Thu, 02 Jul 2026 09:26:10 +0000
Message-ID: <537744.patch.b5754bc25cb0@nixpkgs.nixlore.dev>
In-Reply-To: <537744@nixpkgs.nixlore.dev>
References: <537744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537744/commits/b5754bc25cb0117152af0ab5f1b9800e3b47db3c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/334087322/nixlog/1/tail
Broken by commit 7eb5bba1b9967 / merge #536473 7c191cfee4f4
---
 pkgs/by-name/ta/tamatool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tamatool/package.nix b/pkgs/by-name/ta/tamatool/package.nix
index 53ef7bf144fd..a3bff9f0feac 100644
--- a/pkgs/by-name/ta/tamatool/package.nix
+++ b/pkgs/by-name/ta/tamatool/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Clinux"
     "VERSION=${finalAttrs.version}"
     "CFLAGS+=-I${lib.getInclude SDL2}/include/SDL2"
-    "CFLAGS+=-I${SDL2_image}/include/SDL2"
+    "CFLAGS+=-I${lib.getInclude SDL2_image}/include/SDL2"
     "DIST_PATH=$(out)"
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
