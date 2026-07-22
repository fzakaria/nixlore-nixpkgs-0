From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/67] fluent-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:16 +0000
Message-ID: <544598.patch.1f5996fd4022@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/1f5996fd40228f5958b40022af6dcc60a568ddd5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/fl/fluent-gtk-theme/package.nix | 111 -------------------
 pkgs/top-level/aliases.nix                   |   1 +
 2 files changed, 1 insertion(+), 111 deletions(-)
 delete mode 100644 pkgs/by-name/fl/fluent-gtk-theme/package.nix

diff --git a/pkgs/by-name/fl/fluent-gtk-theme/package.nix b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
deleted file mode 100644
index 5bbc44052e29..000000000000
--- a/pkgs/by-name/fl/fluent-gtk-theme/package.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gitUpdater,
-  gtk-engine-murrine,
-  jdupes,
-  sassc,
-  themeVariants ? [ ], # default: blue
-  colorVariants ? [ ], # default: all
-  sizeVariants ? [ ], # default: standard
-  tweaks ? [ ],
-}:
-
-let
-  pname = "fluent-gtk-theme";
-in
-lib.checkListOfEnum "${pname}: theme variants"
-  [
-    "default"
-    "purple"
-    "pink"
-    "red"
-    "orange"
-    "yellow"
-    "green"
-    "teal"
-    "grey"
-    "all"
-  ]
-  themeVariants
-  lib.checkListOfEnum
-  "${pname}: color variants"
-  [
-    "standard"
-    "light"
-    "dark"
-  ]
-  colorVariants
-  lib.checkListOfEnum
-  "${pname}: size variants"
-  [
-    "standard"
-    "compact"
-  ]
-  sizeVariants
-  lib.checkListOfEnum
-  "${pname}: tweaks"
-  [
-    "solid"
-    "float"
-    "round"
-    "blur"
-    "noborder"
-    "square"
-  ]
-  tweaks
-
-  stdenvNoCC.mkDerivation
-  (finalAttrs: {
-    inherit pname;
-    version = "2025-04-17";
-
-    src = fetchFromGitHub {
-      owner = "vinceliuice";
-      repo = "fluent-gtk-theme";
-      rev = finalAttrs.version;
-      hash = "sha256-AaFj9lG9lWg0a0ksJ0ufoUpsunR3uDhcdb7oSrvAmPI=";
-    };
-
-    nativeBuildInputs = [
-      jdupes
-      sassc
-    ];
-
-    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-    postPatch = ''
-      patchShebangs install.sh
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      name= HOME="$TMPDIR" ./install.sh \
-        ${lib.optionalString (themeVariants != [ ]) "--theme " + toString themeVariants} \
-        ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
-        ${lib.optionalString (sizeVariants != [ ]) "--size " + toString sizeVariants} \
-        ${lib.optionalString (tweaks != [ ]) "--tweaks " + toString tweaks} \
-        --icon nixos \
-        --dest $out/share/themes
-
-      jdupes --quiet --link-soft --recurse $out/share
-
-      runHook postInstall
-    '';
-
-    passthru.updateScript = gitUpdater { };
-
-    meta = {
-      description = "Fluent design gtk theme";
-      changelog = "https://github.com/vinceliuice/Fluent-gtk-theme/releases/tag/${finalAttrs.version}";
-      homepage = "https://github.com/vinceliuice/Fluent-gtk-theme";
-      license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.unix;
-      maintainers = with lib.maintainers; [
-        luftmensch-luftmensch
-        romildo
-      ];
-    };
-  })
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ce1939454086..0d2d6f5a4bf3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -834,6 +834,7 @@ mapAliases {
   fltk13-minimal = warnAlias "'fltk13-minimal' has been renamed to 'fltk_1_3-minimal'" fltk_1_3-minimal; # Added 2026-01-14
   fltk14 = warnAlias "'fltk14' has been renamed to 'fltk_1_4'" fltk_1_4; # Added 2026-01-14
   fltk14-minimal = warnAlias "'fltk14-minimal' has been renamed to 'fltk_1_4-minimal'" fltk_1_4-minimal; # Added 2026-01-14
+  fluent-gtk-theme = throw "'fluent-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   flut-renamer = throw "flut-renamer is unmaintained and has been removed"; # Added 2025-08-26
   flutter324 = throw "flutter324 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
   flutter326 = throw "flutter326 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-06-08
