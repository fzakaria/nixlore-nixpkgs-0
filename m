From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-phosh: drop incorrect `updateScript`
Date: Fri, 24 Oct 2025 21:14:52 +0000
Message-ID: <455367.patch.6316481cdb12@nixpkgs.nixlore.dev>
In-Reply-To: <455367@nixpkgs.nixlore.dev>
References: <455367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455367/commits/6316481cdb129ce568d9e913a65d495e8ae69a1d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script fails to eval:

    $ nix-shell maintainers/scripts/update.nix --argstr package xdg-desktop-portal-phosh
    error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at maintainers/scripts/update.nix:275:3:
          274|   '';
          275|   shellHook = ''
             |   ^
          276|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'updateScript' missing
       at pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix:76:20:
           75|   passthru = {
           76|     updateScript = lib.updateScript { };
             |                    ^
           77|   };
---
 pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
index f65cfd986a98..f36161e79090 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
@@ -72,10 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./cargo_lock_deps_version.patch
   ];
 
-  passthru = {
-    updateScript = lib.updateScript { };
-  };
-
   meta = with lib; {
     description = "A backend implementation for xdg-desktop-portal that is using GTK/GNOME/Phosh to provide interfaces that aren't provided by the GTK portal";
     homepage = "https://gitlab.gnome.org/guidog/xdg-desktop-portal-phosh";
