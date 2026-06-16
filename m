From: "George Huebner" <ghuebner@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xorg-server: enable SECURITY module on darwin
Date: Tue, 16 Jun 2026 18:09:32 +0000
Message-ID: <532397.patch.eb4202e42878@nixpkgs.nixlore.dev>
In-Reply-To: <532397@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397/commits/eb4202e42878c3674857e2d85da9f6d5edd7c129
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for `ssh -X` to work properly.
---
 pkgs/by-name/xo/xorg-server/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 270f23950dbf..05def6678eba 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -152,8 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dxkb_bin_dir=${xkbcomp}/bin"
     "-Dxkb_dir=${xkeyboard-config}/share/X11/xkb"
     "-Dxkb_output_dir=$out/share/X11/xkb/compiled"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+
     "-Dxcsecurity=true"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
