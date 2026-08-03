From: "fullmetalsheep" <23723926+fullmetalsheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgphoto2: fix darwin build
Date: Mon, 03 Aug 2026 03:35:18 +0000
Message-ID: <548661.patch.60afd977dd26@nixpkgs.nixlore.dev>
In-Reply-To: <548661@nixpkgs.nixlore.dev>
References: <548661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548661/commits/60afd977dd26c4f8abeaaf2c915d428bfeb44906
X-GitHub-Login: fullmetalsheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- amended original commit with suggestion by @BatteredBunny applied. Thanks!
---
 pkgs/by-name/li/libgphoto2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
index 3e8043371f34..d9567a060145 100644
--- a/pkgs/by-name/li/libgphoto2/package.nix
+++ b/pkgs/by-name/li/libgphoto2/package.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
     curl
     libxml2
     gd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    gettext
   ];
 
   doInstallCheck = true;
