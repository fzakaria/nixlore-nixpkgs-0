From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] gnome-keyring: add cpe information
Date: Sat, 14 Nov 2026 00:10:46 +0000
Message-ID: <587903.patch.63278f35beb3@nixpkgs.nixlore.dev>
In-Reply-To: <587903@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903/commits/63278f35beb3bb73041f0b7cede69caccdb61a26
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-keyring/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
index 8e2a949adfc8..569cc5282bf2 100644
--- a/pkgs/by-name/gn/gnome-keyring/package.nix
+++ b/pkgs/by-name/gn/gnome-keyring/package.nix
@@ -126,6 +126,9 @@ stdenv.mkDerivation (finalAttrs: {
       # Some stragglers
       lib.licenses.gpl2Plus
     ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" finalAttrs.version // {
+      product = "gnome_keyring";
+    };
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.linux;
   };
