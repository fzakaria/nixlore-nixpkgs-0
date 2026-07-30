From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paper-gtk-theme: drop
Date: Thu, 30 Jul 2026 00:55:40 +0000
Message-ID: <547265.patch.f544c0a28a24@nixpkgs.nixlore.dev>
In-Reply-To: <547265@nixpkgs.nixlore.dev>
References: <547265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547265/commits/f544c0a28a24a7f8780c30e8cc136ef64e74bac7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the source we have (https://github.com/snwh/paper-gtk-theme) no longer
exists, and its closest related dependent from the author seems to be
https://github.com/snwh/paper-icon-theme, which was archived in February
2022.
---
 pkgs/by-name/pa/paper-gtk-theme/package.nix | 40 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/pa/paper-gtk-theme/package.nix

diff --git a/pkgs/by-name/pa/paper-gtk-theme/package.nix b/pkgs/by-name/pa/paper-gtk-theme/package.nix
deleted file mode 100644
index 137aa5243d5d..000000000000
--- a/pkgs/by-name/pa/paper-gtk-theme/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  gtk_engines,
-}:
-
-stdenv.mkDerivation {
-  version = "2016-08-16";
-  pname = "paper-gtk-theme";
-
-  src = fetchFromGitHub {
-    owner = "snwh";
-    repo = "paper-gtk-theme";
-    rev = "f75724fd76fd2e5681a367cca246a51f845320c3";
-    sha256 = "0dqllzjk9ggnbh8vvy2c81p3wq6cj73r30hk7gqhrn8i91w8p896";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  buildInputs = [ gtk_engines ];
-
-  postPatch = ''
-    substituteInPlace Makefile.am --replace '$(DESTDIR)'/usr $out
-  '';
-
-  preferLocalBuild = true;
-
-  meta = {
-    description = "Modern desktop theme suite featuring a mostly flat with a minimal use of shadows for depth";
-    homepage = "https://snwh.org/paper";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [
-      lib.maintainers.simonvandel
-      lib.maintainers.romildo
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fdf28bca49b5..9f8f310aff26 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1850,6 +1850,7 @@ mapAliases {
   pal = throw "pal has been removed, as it was broken"; # Added 2025-08-25
   pam_pgsql = pam-pgsql; # Added 2025-12-16
   pangolin = throw "pangolin has been removed due to lack of maintenance"; # Added 2025-11-17
+  paper-gtk-theme = throw "'paper-gtk-theme' has been removed because its source is no longer available"; # Added 2026-07-30
   paper-plane = throw "'paper-plane' has been removed as it is unmaintained upstream and depends on vulnerable tdlib version."; # Added 2026-02-26
   paperless-ng = throw "'paperless-ng' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2025-10-27
   parcellite = throw "'parcellite' was remove due to lack of maintenance and relying on gtk2"; # Added 2025-10-03
