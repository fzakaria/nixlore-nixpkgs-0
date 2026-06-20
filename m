From: "V3RM1N" <mail@v3rm1n.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoat-desktop: add passthru.updateScript
Date: Sat, 20 Jun 2026 14:52:05 +0000
Message-ID: <533631.patch.dafef2f9446a@nixpkgs.nixlore.dev>
In-Reply-To: <533631@nixpkgs.nixlore.dev>
References: <533631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533631/commits/dafef2f9446a33537667fc0f1ecd82914b38b975
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stoat-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
index 471ab1348038..7dc357f4e479 100644
--- a/pkgs/by-name/st/stoat-desktop/package.nix
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -13,6 +13,7 @@
   nodejs,
   electron_38,
   zip,
+  nix-update-script,
 }:
 let
   electron = electron_38;
@@ -139,6 +140,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open source user-first chat platform";
     homepage = "https://stoat.chat/";
