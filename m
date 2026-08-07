From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pocket-id: fix some test failing after upstream hid some test files behind tags
Date: Fri, 07 Aug 2026 00:09:49 +0000
Message-ID: <550047.patch.36b46d0ac745@nixpkgs.nixlore.dev>
In-Reply-To: <550047@nixpkgs.nixlore.dev>
References: <550047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550047/commits/36b46d0ac7450356e0bc2cd101f68035e85bd6e0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The go builder seems to ignore errors that have e.g. "build constraints
exclude".
---
 pkgs/by-name/po/pocket-id/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index c10b14930880..b115ab8e8bdf 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -38,6 +38,7 @@ buildGo127Module (finalAttrs: {
   '';
 
   checkFlags = [
+    "-tags=unit"
     # requires networking
     "-skip=TestOidcService_downloadAndSaveLogoFromURL"
   ];
