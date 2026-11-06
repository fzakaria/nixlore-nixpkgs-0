From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librsvg: unconditionalize darwin install names patch
Date: Fri, 06 Nov 2026 16:40:03 +0000
Message-ID: <584084.patch.3639d65ae7f1@nixpkgs.nixlore.dev>
In-Reply-To: <584084@nixpkgs.nixlore.dev>
References: <584084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584084/commits/3639d65ae7f1233cf16f817b258cde73c64ba537
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librsvg/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index 74d373b0b705..8b8efaacc7dd 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -65,9 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MfB9k1Da0/iWT9YTwxMJrBYP3vE9+sWd9v0ILeeNbo8=";
   };
 
-  # FIXME: This patch should be made unconditional the next time librsvg is
-  # updated.
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+  patches = [
     # Rebased copy of https://gitlab.gnome.org/GNOME/gtk-osx/-/blob/2c1492036ff92d1c87d7b7a4c3c5a7a3f042f825/patches/librsvg-libpixbufloader-install-names.patch.
     # Fixes https://gitlab.gnome.org/GNOME/librsvg/-/work_items/1161.
     ./librsvg-libpixbufloader-install-names.patch
