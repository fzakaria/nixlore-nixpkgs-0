From: "Avraham Appel" <aappel248@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailspring: add libnotify to rpath
Date: Wed, 19 Nov 2025 13:48:57 +0000
Message-ID: <463194.patch.7311c788eab2@nixpkgs.nixlore.dev>
In-Reply-To: <463194@nixpkgs.nixlore.dev>
References: <463194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463194/commits/7311c788eab29d0094c61bf4ad74cd5f75120dd4
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mailspring uses Electron notifications, which requires libnotify on
Linux.
---
 pkgs/by-name/ma/mailspring/linux.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mailspring/linux.nix b/pkgs/by-name/ma/mailspring/linux.nix
index db2be8ddefcf..a7951dba936c 100644
--- a/pkgs/by-name/ma/mailspring/linux.nix
+++ b/pkgs/by-name/ma/mailspring/linux.nix
@@ -22,6 +22,7 @@
   libgbm,
   libdrm,
   libappindicator,
+  libnotify,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getLib udev)
     libappindicator
     libsecret
+    libnotify
   ];
 
   unpackPhase = ''
