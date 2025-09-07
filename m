From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fsuae-launcher: added passthru.updateScript
Date: Sun, 07 Sep 2025 16:57:39 +0000
Message-ID: <440992.patch.024198a6ae6c@nixpkgs.nixlore.dev>
In-Reply-To: <440992@nixpkgs.nixlore.dev>
References: <440992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440992/commits/024198a6ae6c7e5f598f79382146bf8790cced87
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsuae-launcher/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fs/fsuae-launcher/package.nix b/pkgs/by-name/fs/fsuae-launcher/package.nix
index c3bc8ef782fd..6107c9f461d4 100644
--- a/pkgs/by-name/fs/fsuae-launcher/package.nix
+++ b/pkgs/by-name/fs/fsuae-launcher/package.nix
@@ -6,6 +6,7 @@
   python3Packages,
   stdenv,
   libsForQt5,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${fsuae}/share/fs-uae $out/share/fs-uae
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://fs-uae.net";
     description = "Graphical front-end for the FS-UAE emulator";
