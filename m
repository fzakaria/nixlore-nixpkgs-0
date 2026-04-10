From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sgdboop: add updateScript
Date: Fri, 10 Apr 2026 20:14:20 +0000
Message-ID: <508741.patch.f343eb5592b3@nixpkgs.nixlore.dev>
In-Reply-To: <508741@nixpkgs.nixlore.dev>
References: <508741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508741/commits/f343eb5592b3bb64c6c7a39a78413328d7799e16
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sgdboop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sg/sgdboop/package.nix b/pkgs/by-name/sg/sgdboop/package.nix
index bdec0922001c..67b0956e985a 100644
--- a/pkgs/by-name/sg/sgdboop/package.nix
+++ b/pkgs/by-name/sg/sgdboop/package.nix
@@ -5,6 +5,7 @@
   curl,
   pkg-config,
   wrapGAppsHook3,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sgdboop";
@@ -48,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     curl
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Applying custom artwork to Steam, using SteamGridDB";
     homepage = "https://github.com/SteamGridDB/SGDBoop/";
