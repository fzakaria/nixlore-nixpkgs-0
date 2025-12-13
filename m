From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.icon-hider: remove unused derivation
Date: Sat, 13 Dec 2025 15:50:56 +0000
Message-ID: <470465.patch.384030fff270@nixpkgs.nixlore.dev>
In-Reply-To: <470465@nixpkgs.nixlore.dev>
References: <470465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470465/commits/384030fff270030eba7d25de92071315c5bbb281
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This extension was dropped in #296240 but the derivation was never
removed from the tree.
---
 .../gnome/extensions/icon-hider/default.nix   | 39 -------------------
 1 file changed, 39 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/extensions/icon-hider/default.nix

diff --git a/pkgs/desktops/gnome/extensions/icon-hider/default.nix b/pkgs/desktops/gnome/extensions/icon-hider/default.nix
deleted file mode 100644
index 7a7f959b700e..000000000000
--- a/pkgs/desktops/gnome/extensions/icon-hider/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gnome-shell,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-shell-extension-icon-hider";
-  version = "23";
-
-  src = fetchFromGitHub {
-    owner = "ikalnytskyi";
-    repo = "gnome-shell-extension-icon-hider";
-    rev = "v${version}";
-    sha256 = "18c8zkdrmdbghqqz7b450vhgpykgz25mgigwn2nggcb2lxmvm9ks";
-  };
-
-  passthru = {
-    extensionUuid = "icon-hider@kalnitsky.org";
-    extensionPortalSlug = "icon-hider";
-  };
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/gnome-shell/extensions
-    cp -r "icon-hider@kalnitsky.org" $out/share/gnome-shell/extensions
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Icon Hider is a GNOME Shell extension for managing status area items";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-    platforms = gnome-shell.meta.platforms;
-    homepage = "https://github.com/ikalnytskyi/gnome-shell-extension-icon-hider";
-    broken = versionAtLeast gnome-shell.version "3.32"; # Doesn't support 3.34
-  };
-}
