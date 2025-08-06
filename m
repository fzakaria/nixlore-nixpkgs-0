From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chow-tape-model: fix build
Date: Wed, 06 Aug 2025 18:38:20 +0000
Message-ID: <431533.patch.8e4573ca7e6f@nixpkgs.nixlore.dev>
In-Reply-To: <431533@nixpkgs.nixlore.dev>
References: <431533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431533/commits/8e4573ca7e6f4fd82600de7245003d4f1401a875
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wasn't building anymore because of https://github.com/NixOS/nixpkgs/pull/427813
Remove webkit, as it seems to be unneeded: https://github.com/jatinchowdhury18/AnalogTapeModel/issues/327
---
 pkgs/by-name/ch/chow-tape-model/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ch/chow-tape-model/package.nix b/pkgs/by-name/ch/chow-tape-model/package.nix
index b9f5a5eb3a3a..b3a80202c92c 100644
--- a/pkgs/by-name/ch/chow-tape-model/package.nix
+++ b/pkgs/by-name/ch/chow-tape-model/package.nix
@@ -33,7 +33,6 @@
   python3,
   sqlite,
   stdenv,
-  webkitgtk_4_0,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "chow-tape-model";
@@ -87,7 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
     python3
     sqlite
-    webkitgtk_4_0
   ];
 
   # Link-time-optimization fails without these
