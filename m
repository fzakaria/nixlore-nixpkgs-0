From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shutter: drop
Date: Sun, 21 Sep 2025 03:22:16 +0000
Message-ID: <444850.patch.f8425e6c909a@nixpkgs.nixlore.dev>
In-Reply-To: <444850@nixpkgs.nixlore.dev>
References: <444850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444850/commits/f8425e6c909a9cb8f82adfc7e9695ccccc8fddc0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been broken on nixpkgs since 2023.
---
 doc/release-notes/rl-2511.section.md |   2 +
 pkgs/by-name/sh/shutter/package.nix  | 113 ---------------------------
 pkgs/top-level/aliases.nix           |   1 +
 3 files changed, 3 insertions(+), 113 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shutter/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 2ae1b246f392..222aa3a8ce44 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -137,6 +137,8 @@
 
 - CUDA versions below 12.6 have been removed, as they are unmaintained upstream and depend on end‐of‐life compilers.
 
+- `shutter` has been removed because it has been broken since at least 2023.
+
 - `vmware-horizon-client` was renamed to `omnissa-horizon-client`, following [VMware's sale of their end-user business to Omnissa](https://www.omnissa.com/insights/introducing-omnissa-the-former-vmware-end-user-computing-business/). The binary has been renamed from `vmware-view` to `horizon-client`.
 
 - `neovimUtils.makeNeovimConfig` now uses `customLuaRC` parameter instead of accepting `luaRcContent`. The old usage is deprecated but still works with a warning.
diff --git a/pkgs/by-name/sh/shutter/package.nix b/pkgs/by-name/sh/shutter/package.nix
deleted file mode 100644
index 699b4aac399d..000000000000
--- a/pkgs/by-name/sh/shutter/package.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  perlPackages,
-  wrapGAppsHook3,
-  imagemagick,
-  gdk-pixbuf,
-  librsvg,
-  hicolor-icon-theme,
-  procps,
-  libwnck,
-  libappindicator-gtk3,
-  xdg-utils,
-}:
-
-let
-  perlModules = with perlPackages; [
-    ImageMagick
-    Cairo
-    FileBaseDir
-    FileWhich
-    FileCopyRecursive
-    XMLSimple
-    XMLTwig
-    XMLParser
-    SortNaturally
-    LocaleGettext
-    ProcProcessTable
-    X11Protocol
-    ProcSimple
-    ImageExifTool
-    JSON
-    JSONMaybeXS
-    NetOAuth
-    PathClass
-    LWP
-    LWPProtocolHttps
-    NetDBus
-    TryTiny
-    WWWMechanize
-    HTTPMessage
-    HTTPDate
-    HTMLForm
-    HTMLParser
-    HTMLTagset
-    HTTPCookies
-    EncodeLocale
-    URI
-    CarpAlways
-    GlibObjectIntrospection
-    NumberBytesHuman
-    CairoGObject
-    Readonly
-    Gtk3ImageView
-    Gtk3
-    Glib
-    Pango
-    GooCanvas2
-    GooCanvas2CairoTypes
-    commonsense
-    TypesSerialiser
-  ];
-in
-stdenv.mkDerivation rec {
-  pname = "shutter";
-  version = "0.99.2";
-
-  src = fetchFromGitHub {
-    owner = "shutter-project";
-    repo = "shutter";
-    rev = "v${version}";
-    sha256 = "sha256-o95skSr6rszh0wsHQTpu1GjqCDmde7aygIP+i4XQW9A=";
-  };
-
-  nativeBuildInputs = [ wrapGAppsHook3 ];
-  buildInputs = [
-    perlPackages.perl
-    procps
-    gdk-pixbuf
-    librsvg
-    libwnck
-    libappindicator-gtk3
-    hicolor-icon-theme
-  ]
-  ++ perlModules;
-
-  makeFlags = [
-    "prefix=${placeholder "out"}"
-  ];
-
-  postPatch = ''
-    patchShebangs po2mo.sh
-  '';
-
-  preFixup = ''
-    # make xdg-open overrideable at runtime
-    gappsWrapperArgs+=(
-      --set PERL5LIB ${perlPackages.makePerlPath perlModules} \
-      --prefix PATH : ${lib.makeBinPath [ imagemagick ]}
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
-    )
-  '';
-
-  meta = with lib; {
-    description = "Screenshot and annotation tool";
-    mainProgram = "shutter";
-    homepage = "https://shutter-project.org/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = [ maintainers.bjornfor ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 043041e28f8f..64d616f66a91 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2276,6 +2276,7 @@ mapAliases {
   shallot = throw "'shallot' has been removed as it is broken and the upstream repository was removed. Consider using 'mkp224o'"; # Added 2025-03-16
   shell-hist = throw "'shell-hist' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   shipyard = jumppad; # Added 2023-06-06
+  shutter = throw "`shutter` has been removed because it has been broken since at least 2023."; # Added 2025-09-20
   siduck76-st = st-snazzy; # Added 2024-12-24
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   signald = throw "'signald' has been removed due to lack of upstream maintenance"; # Added 2025-05-17
