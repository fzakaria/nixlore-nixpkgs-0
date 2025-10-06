From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rmg: disable discord-rpc
Date: Mon, 06 Oct 2025 18:04:42 +0000
Message-ID: <449212.patch.12fd35f8220c@nixpkgs.nixlore.dev>
In-Reply-To: <449212@nixpkgs.nixlore.dev>
References: <449212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449212/commits/12fd35f8220ca4cd6e8802eea5d929b1b6955151
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/rm/rmg/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index d1b4b79a0301..fe3fd28bae09 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -25,6 +25,7 @@
   withWayland ? false,
   # Affects final license
   withAngrylionRdpPlus ? false,
+  withDiscordRpc ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -48,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    discord-rpc
     freetype
     hidapi
     libpng
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     xdg-user-dirs
     zlib
   ]
+  ++ lib.optional withDiscordRpc discord-rpc
   ++ (
     with qt6Packages;
     [
@@ -78,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     # everything else.
     (lib.cmakeBool "NO_RUST" true)
     (lib.cmakeBool "USE_ANGRYLION" withAngrylionRdpPlus)
+    (lib.cmakeBool "DISCORD_RPC" withDiscordRpc) # Remove with 0.8.4 update
   ];
 
   qtWrapperArgs =
