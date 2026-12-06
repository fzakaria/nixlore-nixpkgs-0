From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] mtools: enable strictDeps
Date: Sun, 06 Dec 2026 17:28:45 +0000
Message-ID: <598381.patch.f5a39cbe2e20@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/f5a39cbe2e20b6e591c17bf844a6e8ec95a004a5
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtools/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mt/mtools/package.nix b/pkgs/by-name/mt/mtools/package.nix
index cfdf1a32cff3..8ea615275a62 100644
--- a/pkgs/by-name/mt/mtools/package.nix
+++ b/pkgs/by-name/mt/mtools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   libiconv,
 }:
 
@@ -20,7 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
+  strictDeps = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the installed scripts
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
 
   enableParallelBuilding = true;
 
