From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dosfstools: add update script
Date: Thu, 12 Nov 2026 15:48:31 +0000
Message-ID: <587246.patch.8bd3ce042221@nixpkgs.nixlore.dev>
In-Reply-To: <587246@nixpkgs.nixlore.dev>
References: <587246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587246/commits/8bd3ce042221e857ab28317951715d32bf2caf0b
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosfstools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/do/dosfstools/package.nix b/pkgs/by-name/do/dosfstools/package.nix
index f48858bd4dbc..c7ae0ae954ca 100644
--- a/pkgs/by-name/do/dosfstools/package.nix
+++ b/pkgs/by-name/do/dosfstools/package.nix
@@ -8,6 +8,7 @@
   libiconv,
   gettext,
   xxd,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -62,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [ xxd ];
   doCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Utilities for creating and checking FAT and VFAT file systems";
     homepage = "https://github.com/dosfstools/dosfstools";
