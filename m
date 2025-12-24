From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] waywall: add wrapper with xwayland
Date: Wed, 24 Dec 2025 18:02:38 +0000
Message-ID: <473901.patch.764b73813c5c@nixpkgs.nixlore.dev>
In-Reply-To: <473901@nixpkgs.nixlore.dev>
References: <473901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473901/commits/764b73813c5c29f3bd7d438adec204fb9ee54e9d
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is required for waywall to launch an xwayland instance, for example
to be able to use Ninjabrain-Bot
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
 
