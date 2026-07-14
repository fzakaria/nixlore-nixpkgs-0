From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pocket-id: fix some test failing after upstream hid some test files behind tags
Date: Tue, 14 Jul 2026 10:08:36 +0000
Message-ID: <541751.patch.011fa9caf62a@nixpkgs.nixlore.dev>
In-Reply-To: <541751@nixpkgs.nixlore.dev>
References: <541751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541751/commits/011fa9caf62a5d88a81baec1efa3b08b30d55a33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The go builder seems to ignore errors that have e.g. "build constraints
exclude".

(cherry picked from commit 36b46d0ac7450356e0bc2cd101f68035e85bd6e0)
---
 pkgs/by-name/po/pocket-id/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index a272f6b422a0..54e56b62f27c 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -38,6 +38,7 @@ buildGo127Module (finalAttrs: {
   '';
 
   checkFlags = [
+    "-tags=unit"
     # requires networking
     "-skip=TestOidcService_downloadAndSaveLogoFromURL"
   ];
