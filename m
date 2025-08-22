From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] krename: drop
Date: Fri, 22 Aug 2025 08:03:19 +0000
Message-ID: <435812.patch.40528dc1d684@nixpkgs.nixlore.dev>
In-Reply-To: <435812@nixpkgs.nixlore.dev>
References: <435812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435812/commits/40528dc1d684093743948f58789b643e9b5163ac
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/krename/default.nix | 68 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            |  1 -
 3 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/misc/krename/default.nix

diff --git a/pkgs/applications/misc/krename/default.nix b/pkgs/applications/misc/krename/default.nix
deleted file mode 100644
index fd385e7eddfe..000000000000
--- a/pkgs/applications/misc/krename/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  mkDerivation,
-  fetchurl,
-  fetchpatch,
-  lib,
-  extra-cmake-modules,
-  kdoctools,
-  wrapGAppsHook3,
-  kconfig,
-  kinit,
-  kjsembed,
-  taglib,
-  exiv2,
-  podofo_0_9,
-  kcrash,
-}:
-
-let
-  pname = "krename";
-  version = "5.0.2";
-
-in
-mkDerivation rec {
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${version}/src/${name}.tar.xz";
-    sha256 = "sha256-sjxgp93Z9ttN1/VaxV/MqKVY+miq+PpcuJ4er2kvI+0=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "fix-build-with-exiv2-0.28.patch";
-      url = "https://invent.kde.org/utilities/krename/-/commit/e7dd767a9a1068ee1fe1502c4d619b57d3b12add.patch";
-      hash = "sha256-JpLVbegRHJbXi/Z99nZt9kgNTetBi+L9GfKv5s3LAZw=";
-    })
-  ];
-
-  buildInputs = [
-    taglib
-    exiv2
-    podofo_0_9
-  ];
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    kdoctools
-    wrapGAppsHook3
-  ];
-
-  propagatedBuildInputs = [
-    kconfig
-    kcrash
-    kinit
-    kjsembed
-  ];
-
-  NIX_LDFLAGS = "-ltag";
-
-  meta = with lib; {
-    description = "Powerful batch renamer for KDE";
-    mainProgram = "krename";
-    homepage = "https://kde.org/applications/utilities/krename/";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ peterhoeg ];
-    inherit (kconfig.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 97672f03762d..0287f427a4b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1248,6 +1248,7 @@ mapAliases {
   kramdown-rfc2629 = throw "'kramdown-rfc2629' has been renamed to/replaced by 'rubyPackages.kramdown-rfc2629'"; # Converted to throw 2024-10-17
   krb5Full = krb5;
   kreative-square-fonts = throw "'kreative-square-fonts' has been renamed to 'kreative-square'"; # Added 2025-04-16
+  krename = throw "'krename' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
   krita-beta = throw "'krita-beta' has been renamed to/replaced by 'krita'"; # Converted to throw 2024-10-17
   krun = throw "'krun' has been renamed to/replaced by 'muvm'"; # Added 2025-05-01
   kubei = kubeclarity; # Added 2023-05-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ef438ef7f4a..c35231b9cec3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3322,7 +3322,6 @@ with pkgs;
 
   kio-fuse = libsForQt5.callPackage ../tools/filesystems/kio-fuse { };
 
-  krename = libsForQt5.callPackage ../applications/misc/krename { };
 
   krunner-pass = libsForQt5.callPackage ../tools/security/krunner-pass { };
 
