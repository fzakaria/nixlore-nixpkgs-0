From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] blackbox-terminal: add update script
Date: Sat, 26 Sep 2026 15:52:05 +0000
Message-ID: <567193.patch.c8082540122b@nixpkgs.nixlore.dev>
In-Reply-To: <567193@nixpkgs.nixlore.dev>
References: <567193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567193/commits/c8082540122bf9c5cb2cca3985290ff826b8b897
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackbox-terminal/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bl/blackbox-terminal/package.nix b/pkgs/by-name/bl/blackbox-terminal/package.nix
index 53b59a0efad5..e33607ecc19e 100644
--- a/pkgs/by-name/bl/blackbox-terminal/package.nix
+++ b/pkgs/by-name/bl/blackbox-terminal/package.nix
@@ -17,6 +17,7 @@
   python3,
   desktop-file-utils,
   wrapGAppsHook4,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -58,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     libgee
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Elegant and customizable terminal for GNOME";
     homepage = "https://gitlab.gnome.org/raggesilver/blackbox";
