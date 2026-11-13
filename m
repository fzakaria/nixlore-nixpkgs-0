From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripgrep: fix static build
Date: Fri, 13 Nov 2026 10:03:01 +0000
Message-ID: <587590.patch.dd3b2eeb2f71@nixpkgs.nixlore.dev>
In-Reply-To: <587590@nixpkgs.nixlore.dev>
References: <587590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587590/commits/dd3b2eeb2f71c21bae373f4335ef00f5cd9deb48
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripgrep/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/ripgrep/package.nix b/pkgs/by-name/ri/ripgrep/package.nix
index 3f006d2bc400..4cecb4b874fa 100644
--- a/pkgs/by-name/ri/ripgrep/package.nix
+++ b/pkgs/by-name/ri/ripgrep/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   withPCRE2 ? true,
   pcre2,
+  rust-jemalloc-sys,
   writableTmpDirAsHomeHook,
 }:
 
@@ -35,7 +36,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook # required for wine when cross-compiling to Windows
   ]
   ++ lib.optional withPCRE2 pkg-config;
-  buildInputs = lib.optional withPCRE2 pcre2;
+  buildInputs =
+    lib.optional withPCRE2 pcre2 ++ lib.optional stdenv.hostPlatform.isStatic rust-jemalloc-sys;
 
   buildFeatures = lib.optional withPCRE2 "pcre2";
 
