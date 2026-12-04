From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mtools: enable strictDeps
Date: Fri, 04 Dec 2026 08:09:56 +0000
Message-ID: <597400.patch.f5a39cbe2e20@nixpkgs.nixlore.dev>
In-Reply-To: <597400@nixpkgs.nixlore.dev>
References: <597400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597400/commits/f5a39cbe2e20b6e591c17bf844a6e8ec95a004a5
X-GitHub-Login: yzhou216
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
 
