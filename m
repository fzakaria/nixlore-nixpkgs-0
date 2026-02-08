From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdisk: Fix build
Date: Sun, 08 Feb 2026 17:54:37 +0000
Message-ID: <488404.patch.1dc0b8503ee3@nixpkgs.nixlore.dev>
In-Reply-To: <488404@nixpkgs.nixlore.dev>
References: <488404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488404/commits/1dc0b8503ee3674fa661dd565b957033800e7ef7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old code, not compatible with C23.
---
 pkgs/by-name/pd/pdisk/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdisk/package.nix b/pkgs/by-name/pd/pdisk/package.nix
index 91dfb61b3b3b..772dd2353c4d 100644
--- a/pkgs/by-name/pd/pdisk/package.nix
+++ b/pkgs/by-name/pd/pdisk/package.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace makefile \
-      --replace-fail 'cc' '${stdenv.cc.targetPrefix}cc'
+      --replace-fail 'cc' '${stdenv.cc.targetPrefix}cc' \
+      --replace-fail 'CFLAGS = ' 'CFLAGS = -std=c99 '
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace makefile \
