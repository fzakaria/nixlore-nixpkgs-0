From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libchewing: add updateScript
Date: Mon, 17 Nov 2025 05:37:49 +0000
Message-ID: <462478.patch.1ef8057f40f9@nixpkgs.nixlore.dev>
In-Reply-To: <462478@nixpkgs.nixlore.dev>
References: <462478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462478/commits/1ef8057f40f998f6e06dc94ebb67717a0209c540
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchewing/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
index 07f25dd44cdb..73baa0f34cc1 100644
--- a/pkgs/by-name/li/libchewing/package.nix
+++ b/pkgs/by-name/li/libchewing/package.nix
@@ -8,6 +8,7 @@
   rustPlatform,
   cargo,
   rustc,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     corrosion
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Intelligent Chinese phonetic input method";
     homepage = "https://chewing.im/";
