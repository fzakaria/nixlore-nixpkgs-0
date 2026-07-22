From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/67] adapta-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:01 +0000
Message-ID: <544598.patch.f291f0ec1fc1@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/f291f0ec1fc1e6d990637500654dc57e58a49735
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/ad/adapta-gtk-theme/package.nix | 67 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 67 deletions(-)
 delete mode 100644 pkgs/by-name/ad/adapta-gtk-theme/package.nix

diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
deleted file mode 100644
index 670cff3ad815..000000000000
--- a/pkgs/by-name/ad/adapta-gtk-theme/package.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  parallel,
-  sassc,
-  inkscape,
-  libxml2,
-  glib,
-  gdk-pixbuf,
-  librsvg,
-  gtk-engine-murrine,
-  gnome-shell,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "adapta-gtk-theme";
-  version = "3.95.0.11";
-
-  src = fetchFromGitHub {
-    owner = "adapta-project";
-    repo = "adapta-gtk-theme";
-    tag = finalAttrs.version;
-    sha256 = "19skrhp10xx07hbd0lr3d619vj2im35d8p9rmb4v4zacci804q04";
-  };
-
-  preferLocalBuild = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    parallel
-    sassc
-    inkscape
-    libxml2
-    glib.dev
-    gnome-shell
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    librsvg
-  ];
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  postPatch = "patchShebangs .";
-
-  configureFlags = [
-    "--disable-gtk_legacy"
-    "--disable-gtk_next"
-    "--disable-unity"
-  ];
-
-  meta = {
-    description = "Adaptive GTK theme based on Material Design Guidelines";
-    homepage = "https://github.com/adapta-project/adapta-gtk-theme";
-    license = with lib.licenses; [
-      gpl2
-      cc-by-sa-30
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ romildo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cc35c07390ed..c8167d675c2a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -272,6 +272,7 @@ mapAliases {
   abseil-cpp_202301 = throw "abseil-cpp_202301 has been removed as it was unused in tree"; # Added 2025-08-09
   abseil-cpp_202501 = throw "abseil-cpp_202501 has been removed as it was unused in tree"; # Added 2025-09-15
   acd-cli = throw "adc-cli has been removed as it was unmaintained"; # Added 2026-05-02
+  adapta-gtk-theme = throw "'adapta-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   adjustor = throw "adjustor has been removed as it part of the 'handheld-daemon' package"; # Added 2025-11-16
   adminer-pematon = throw "'adminer-pematon' has been renamed to/replaced by 'adminneo'"; # Converted to throw 2025-10-27
   adminerneo = throw "'adminerneo' has been renamed to/replaced by 'adminneo'"; # Converted to throw 2025-10-27
