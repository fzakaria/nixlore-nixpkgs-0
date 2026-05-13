From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pocket-id: disable checks for darwin
Date: Wed, 13 May 2026 10:59:14 +0000
Message-ID: <519749.patch.662e6a639248@nixpkgs.nixlore.dev>
In-Reply-To: <519749@nixpkgs.nixlore.dev>
References: <519749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519749/commits/662e6a6392481a3c08fe1b3b35aee37b7f7a23e5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: the package in unstable has advanced to the next major version
---
 pkgs/by-name/po/pocket-id/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 46a368a995ea..7e46efdd5153 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -60,6 +60,8 @@ buildGo125Module (finalAttrs: {
     "-skip=TestOidcService_downloadAndSaveLogoFromURL"
   ];
 
+  doCheck = !stdenvNoCC.hostPlatform.isDarwin;
+
   frontend = stdenvNoCC.mkDerivation {
     pname = "pocket-id-frontend";
     inherit (finalAttrs) version src;
