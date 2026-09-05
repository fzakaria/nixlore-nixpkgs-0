From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pangomm_2_42: drop
Date: Sat, 05 Sep 2026 07:14:13 +0000
Message-ID: <560130.patch.879c5a1f0ecb@nixpkgs.nixlore.dev>
In-Reply-To: <560130@nixpkgs.nixlore.dev>
References: <560130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560130/commits/879c5a1f0ecb5662d14a4ba828de676cf592abc7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of pangomm is unused and has been unmaintained upstream
since January 2021 [1].

[1] https://gitlab.gnome.org/GNOME/pangomm/-/tree/pangomm-2-42
---
 ...42.2-add-missing-include-attrlist.cc.patch | 12 ---
 pkgs/development/libraries/pangomm/2.42.nix   | 82 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 1 insertion(+), 96 deletions(-)
 delete mode 100644 pkgs/development/libraries/pangomm/2.42.2-add-missing-include-attrlist.cc.patch
 delete mode 100644 pkgs/development/libraries/pangomm/2.42.nix

diff --git a/pkgs/development/libraries/pangomm/2.42.2-add-missing-include-attrlist.cc.patch b/pkgs/development/libraries/pangomm/2.42.2-add-missing-include-attrlist.cc.patch
deleted file mode 100644
index 019c2dec2bc9..000000000000
--- a/pkgs/development/libraries/pangomm/2.42.2-add-missing-include-attrlist.cc.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/untracked/pango/pangomm/attrlist.cc b/untracked/pango/pangomm/attrlist.cc
-index 76c3341..0c6d68d 100755
---- a/untracked/pango/pangomm/attrlist.cc
-+++ b/untracked/pango/pangomm/attrlist.cc
-@@ -3,6 +3,7 @@
- 
- #include <glibmm.h>
- 
-+#include <pango-1.0/pango/pango-markup.h>
- #include <pangomm/attrlist.h>
- #include <pangomm/private/attrlist_p.h>
- 
diff --git a/pkgs/development/libraries/pangomm/2.42.nix b/pkgs/development/libraries/pangomm/2.42.nix
deleted file mode 100644
index 51d397cca17b..000000000000
--- a/pkgs/development/libraries/pangomm/2.42.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  meson,
-  ninja,
-  python3,
-  pango,
-  glibmm,
-  cairomm_1_0,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pangomm";
-  version = "2.42.2";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
-    sha256 = "sha256-GyTJJiSuEnXMtXdYF10198Oa0zQtjAtLpg8NmEnS0Io=";
-  };
-
-  patches = [
-    # Fixes a missing include leading to build failures while compiling `attrlist.cc` (as outlined by @dslm4515 [1])
-    # Note that the files in that directory are generated and not tracked in Git [2], which is why we can't simply
-    # try to cherry-pick an upstream patch from future versions.
-    # [1]: https://github.com/dslm4515/BMLFS/issues/16#issuecomment-914624797
-    # [2]: https://github.com/GNOME/pangomm/tree/master/untracked
-    ./2.42.2-add-missing-include-attrlist.cc.patch
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    python3
-  ];
-  propagatedBuildInputs = [
-    pango
-    glibmm
-    cairomm_1_0
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "pangomm";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    broken =
-      (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isDarwin;
-    description = "C++ interface to the Pango text rendering library";
-    homepage = "https://www.pango.org/";
-    license = with lib.licenses; [
-      lgpl2
-      lgpl21
-    ];
-    maintainers = with lib.maintainers; [
-      raskin
-    ];
-    platforms = lib.platforms.unix;
-
-    longDescription = ''
-      Pango is a library for laying out and rendering of text, with an
-      emphasis on internationalization.  Pango can be used anywhere
-      that text layout is needed, though most of the work on Pango so
-      far has been done in the context of the GTK widget toolkit.
-      Pango forms the core of text and font handling for GTK.
-    '';
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f3b83d44a238..d419cc1c18d5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1953,6 +1953,7 @@ mapAliases {
   pal = throw "pal has been removed, as it was broken"; # Added 2025-08-25
   pam_pgsql = pam-pgsql; # Added 2025-12-16
   pangolin = throw "pangolin has been removed due to lack of maintenance"; # Added 2025-11-17
+  pangomm_2_42 = throw "'pangomm_2_42' has been removed as this version of pangomm was unused in nixpkgs and unmaintained upstream"; # Added 2026-09-05
   paper-gtk-theme = throw "'paper-gtk-theme' has been removed because its source is no longer available"; # Added 2026-07-30
   paper-plane = throw "'paper-plane' has been removed as it is unmaintained upstream and depends on vulnerable tdlib version."; # Added 2026-02-26
   paperless-ng = throw "'paperless-ng' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4e905968199..a5557ebcf583 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5768,8 +5768,6 @@ with pkgs;
 
   pangomm_2_48 = callPackage ../development/libraries/pangomm/2.48.nix { };
 
-  pangomm_2_42 = callPackage ../development/libraries/pangomm/2.42.nix { };
-
   gtk2-x11 = gtk2.override {
     cairo = cairo.override { x11Support = true; };
     pango = pango.override {
