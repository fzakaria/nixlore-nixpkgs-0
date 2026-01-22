From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sequoia-sqop: use finalAttrs pattern
Date: Thu, 22 Jan 2026 00:54:24 +0000
Message-ID: <482495.patch.c7a743e957ac@nixpkgs.nixlore.dev>
In-Reply-To: <482495@nixpkgs.nixlore.dev>
References: <482495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482495/commits/c7a743e957acac14b5993af46f71deb8c747ebd8
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sqop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sqop/package.nix b/pkgs/by-name/se/sequoia-sqop/package.nix
index 176a5da4077c..0e9c96177161 100644
--- a/pkgs/by-name/se/sequoia-sqop/package.nix
+++ b/pkgs/by-name/se/sequoia-sqop/package.nix
@@ -9,7 +9,7 @@
   pkg-config,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sequoia-sqop";
   version = "0.37.3";
 
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
     # From some reason the repository is not sequoia-sqop - like the command
     # generated etc
     repo = "sequoia-sop";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7fyItwtzNia97fbLJ1YkpkS7KmCo3I81uksh3lNvxwU=";
   };
 
@@ -60,4 +60,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ doronbehar ];
     mainProgram = "sqop";
   };
-}
+})
