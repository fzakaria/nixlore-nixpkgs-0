From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] gnome2.gnome-common: drop
Date: Thu, 23 Jul 2026 14:52:43 +0000
Message-ID: <544888.patch.0da0d7f7d8fe@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/0da0d7f7d8fe9574ade0ccf0c9ab09f073823984
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome-common has been long deprecated upstream, and was unused in
Nixpkgs.
---
 pkgs/desktops/gnome-2/default.nix             |  4 +--
 .../gnome-2/platform/gnome-common/default.nix | 26 -------------------
 2 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/platform/gnome-common/default.nix

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 8f0f644907ef..e05c6627f5d9 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -24,9 +24,6 @@ lib.makeScope pkgs.newScope (
 
     libgnomecanvas = callPackage ./platform/libgnomecanvas { };
 
-    # for git-head builds
-    gnome-common = callPackage ./platform/gnome-common { };
-
     gtkglext = callPackage ./platform/gtkglext { };
 
     #### DESKTOP
@@ -62,6 +59,7 @@ lib.makeScope pkgs.newScope (
   gnomeicontheme = throw "gnome2.gnomeicontheme has been removed, please use top-level gnome-icon-theme";
   gnome_common = throw "gnome2.gnome_common has been removed, please use top-level gnome-common";
 
+  gnome-common = throw "gnome2.gnome-common has been removed as it was deprecated upstream and unused in Nixpkgs"; # Added 2026-07-23
   gnome_mime_data = throw "gnome2.gnome_mime_data has been removed as it was unused in Nixpkgs"; # 2026-07-23
   gnome_python = throw "gnome2.gnome_python has been removed"; # 2023-01-14
   gnome_python_desktop = throw "gnome2.gnome_python_desktop has been removed"; # 2023-01-14
diff --git a/pkgs/desktops/gnome-2/platform/gnome-common/default.nix b/pkgs/desktops/gnome-2/platform/gnome-common/default.nix
deleted file mode 100644
index 8fc9d7a51a30..000000000000
--- a/pkgs/desktops/gnome-2/platform/gnome-common/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  which,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-common";
-  version = "2.34.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-common/${lib.versions.majorMinor version}/gnome-common-${version}.tar.bz2";
-    sha256 = "1pz13mpp09q5s3bikm8ml92s1g0scihsm4iipqv1ql3mp6d4z73s";
-  };
-
-  propagatedBuildInputs = [ which ]; # autogen.sh which is using gnome-common tends to require which
-
-  patches = [
-    (fetchurl {
-      name = "gnome-common-patch";
-      url = "https://bug697543.bugzilla-attachments.gnome.org/attachment.cgi?id=240935";
-      sha256 = "17abp7czfzirjm7qsn2czd03hdv9kbyhk3lkjxg2xsf5fky7z7jl";
-    })
-  ];
-}
