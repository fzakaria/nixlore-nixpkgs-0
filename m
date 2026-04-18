From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rofi-games: add updateScript
Date: Sat, 18 Apr 2026 16:49:40 +0000
Message-ID: <511185.patch.73b82cd27dc9@nixpkgs.nixlore.dev>
In-Reply-To: <511185@nixpkgs.nixlore.dev>
References: <511185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511185/commits/73b82cd27dc9ed03780061ca7aa26d88f57a69a5
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-games/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ro/rofi-games/package.nix b/pkgs/by-name/ro/rofi-games/package.nix
index 50ffb68edf76..8ea0db78aaf5 100644
--- a/pkgs/by-name/ro/rofi-games/package.nix
+++ b/pkgs/by-name/ro/rofi-games/package.nix
@@ -11,6 +11,7 @@
   cairo,
   pango,
   sqlite,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/Rolv-Apneseth/rofi-games/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     description = "Rofi plugin which adds a mode that will list available games for launch along with their box art";
