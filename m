From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/67] nightfox-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:40 +0000
Message-ID: <544598.patch.93a9713d3b54@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/93a9713d3b5455f7ec679afd1fe0725aa638688a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 .../by-name/ni/nightfox-gtk-theme/package.nix | 125 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 2 files changed, 1 insertion(+), 125 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nightfox-gtk-theme/package.nix

diff --git a/pkgs/by-name/ni/nightfox-gtk-theme/package.nix b/pkgs/by-name/ni/nightfox-gtk-theme/package.nix
deleted file mode 100644
index 66719dbb2fa5..000000000000
--- a/pkgs/by-name/ni/nightfox-gtk-theme/package.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  sassc,
-  gnome-themes-extra,
-  gtk-engine-murrine,
-  unstableGitUpdater,
-  colorVariants ? [ ],
-  sizeVariants ? [ ],
-  themeVariants ? [ ],
-  tweakVariants ? [ ],
-  iconVariants ? [ ],
-}:
-
-let
-  pname = "nightfox-gtk-theme";
-  colorVariantList = [
-    "dark"
-    "light"
-  ];
-  sizeVariantList = [
-    "compact"
-    "standard"
-  ];
-  themeVariantList = [
-    "default"
-    "green"
-    "grey"
-    "orange"
-    "pink"
-    "purple"
-    "red"
-    "teal"
-    "yellow"
-    "all"
-  ];
-  tweakVariantList =
-    map (scheme: scheme + "fox") [
-      "carbon"
-      "dusk"
-      "nord"
-      "tera"
-    ]
-    ++ [
-      "black"
-      "float"
-      "outline"
-      "macos"
-    ];
-  iconVariantList = [
-    "Duskfox"
-    "Duskfox-Alt"
-    "Duskfox-Alt-2"
-    "Duskfox-Alt-3"
-  ];
-in
-lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib.checkListOfEnum
-  "${pname}: sizeVariants"
-  sizeVariantList
-  sizeVariants
-  lib.checkListOfEnum
-  "${pname}: themeVariants"
-  themeVariantList
-  themeVariants
-  lib.checkListOfEnum
-  "${pname}: tweakVariants"
-  tweakVariantList
-  tweakVariants
-  lib.checkListOfEnum
-  "${pname}: iconVariants"
-  iconVariantList
-  iconVariants
-
-  stdenvNoCC.mkDerivation
-  {
-    inherit pname;
-    version = "0-unstable-2025-10-23";
-
-    src = fetchFromGitHub {
-      owner = "Fausto-Korpsvart";
-      repo = "Nightfox-GTK-Theme";
-      rev = "f0212f2aa0d3d6cc0b313020d2d0122f313eafc9";
-      hash = "sha256-KZR5vuMQnLa7AK77YB11BqgqwQHVVFfIe/rXzcocbwk=";
-    };
-
-    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-    nativeBuildInputs = [ sassc ];
-    buildInputs = [ gnome-themes-extra ];
-
-    dontBuild = true;
-
-    passthru.updateScript = unstableGitUpdater { };
-
-    postPatch = ''
-      patchShebangs themes/install.sh
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/share/themes
-      cd themes
-      ./install.sh -n Nightfox \
-      ${lib.optionalString (colorVariants != [ ]) "-c " + toString colorVariants} \
-      ${lib.optionalString (sizeVariants != [ ]) "-s " + toString sizeVariants} \
-      ${lib.optionalString (themeVariants != [ ]) "-t " + toString themeVariants} \
-      ${lib.optionalString (tweakVariants != [ ]) "--tweaks " + toString tweakVariants} \
-      -d "$out/share/themes"
-      cd ../icons
-      ${lib.optionalString (iconVariants != [ ]) ''
-        mkdir -p $out/share/icons
-        cp -a ${toString (map (v: "${v}") iconVariants)} $out/share/icons/
-      ''}
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "GTK theme based on the Nightfox colour palette";
-      homepage = "https://github.com/Fausto-Korpsvart/Nightfox-GTK-Theme";
-      license = lib.licenses.gpl3Plus;
-      platforms = lib.platforms.unix;
-      maintainers = [ ];
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d7789c7c463..b613c6c23154 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1706,6 +1706,7 @@ mapAliases {
   nfstrace = throw "nfstrace has been removed, as it was broken"; # Added 2025-08-25
   nginxQuic = throw "'nginxQuic' has been removed. QUIC support is now available in the default nginx builds.";
   ngrid = throw "'ngrid' has been removed as it has been unmaintained upstream and broken"; # Added 2025-11-15
+  nightfox-gtk-theme = throw "'nightfox-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   nim1 = throw "'nim1' has reached EOL, please use 'nim'"; # Added 2026-03-06
   nim-unwrapped-1 = throw "'nim-unwrapped-1' has reached EOL, please use 'nim-unwrapped'"; # Added 2026-03-06
   nim-unwrapped-2 = throw "'nim-unwrapped-2' has been upgraded and removed, please use 'nim-unwrapped'"; # Added 2026-03-06
