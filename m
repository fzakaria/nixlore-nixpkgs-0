From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] waywall: add wrapper with xwayland
Date: Sun, 11 Jan 2026 16:22:38 +0000
Message-ID: <479079.patch.dfb99f975f79@nixpkgs.nixlore.dev>
In-Reply-To: <479079@nixpkgs.nixlore.dev>
References: <479079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479079/commits/dfb99f975f79ed216b2980e818826d8a00e96d1f
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is required for waywall to launch an xwayland instance, for example
to be able to use Ninjabrain-Bot

(cherry picked from commit 764b73813c5c29f3bd7d438adec204fb9ee54e9d)
---
 pkgs/by-name/wa/waywall/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wa/waywall/package.nix b/pkgs/by-name/wa/waywall/package.nix
index 597692add9a1..8eaf30bbfed6 100644
--- a/pkgs/by-name/wa/waywall/package.nix
+++ b/pkgs/by-name/wa/waywall/package.nix
@@ -6,6 +6,7 @@
   libspng,
   libxkbcommon,
   luajit,
+  makeWrapper,
   meson,
   ninja,
   pkg-config,
@@ -27,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    makeWrapper
     meson
     ninja
     pkg-config
@@ -49,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm755 waywall/waywall -t $out/bin
 
+    wrapProgram $out/bin/waywall \
+      --prefix PATH : ${lib.makeBinPath [ xwayland ]}
+
     runHook postInstall
   '';
 
