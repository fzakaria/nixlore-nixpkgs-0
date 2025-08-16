From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] azahar: add update script
Date: Sat, 16 Aug 2025 18:23:23 +0000
Message-ID: <434282.patch.f7a5a81a1b23@nixpkgs.nixlore.dev>
In-Reply-To: <434282@nixpkgs.nixlore.dev>
References: <434282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434282/commits/f7a5a81a1b236d2eda1fd985c138d7ac6fdd94ec
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/az/azahar/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 824845a0bc6f..98e2b8641f05 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -43,6 +43,7 @@
   enableSSE42 ? true, # Disable if your hardware doesn't support SSE 4.2 (mainly CPUs before 2011)
   gamemode,
   enableGamemode ? lib.meta.availableOn stdenv.hostPlatform gamemode,
+  nix-update-script,
 }:
 let
   inherit (lib)
@@ -149,6 +150,8 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "ENABLE_SSE42" enableSSE42)
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open-source 3DS emulator project based on Citra";
     homepage = "https://github.com/azahar-emu/azahar";
