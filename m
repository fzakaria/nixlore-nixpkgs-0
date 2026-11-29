From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plantuml-c4: drop
Date: Sun, 29 Nov 2026 10:43:58 +0000
Message-ID: <594974.patch.2d0ff09c4e82@nixpkgs.nixlore.dev>
In-Reply-To: <594974@nixpkgs.nixlore.dev>
References: <594974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594974/commits/2d0ff09c4e824d9bb52d5fc3a8589831d7d82df6
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plantuml comes with a standard library of foreign design goodies for
quite some time now.
---
 pkgs/by-name/pl/plantuml-c4/package.nix | 89 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 89 deletions(-)
 delete mode 100644 pkgs/by-name/pl/plantuml-c4/package.nix

diff --git a/pkgs/by-name/pl/plantuml-c4/package.nix b/pkgs/by-name/pl/plantuml-c4/package.nix
deleted file mode 100644
index 2dbe0e632d5c..000000000000
--- a/pkgs/by-name/pl/plantuml-c4/package.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  jre,
-  makeWrapper,
-  plantuml-c4,
-  plantuml,
-  runCommand,
-}:
-
-# The C4-PlantUML docs say that it suffices to run plantuml with the
-# -DRELATIVE_INCLUDE="..." arg to make plantuml find the C4 templates
-# when included like "!include C4_Container.puml".
-# Unfortunately, this is not sufficient in practise, when the path is not ".".
-# What helps is setting -Dplantuml.include.path="..." *before* the jar
-# parameter.
-# The -DRELATIVE_INCLUDE param then *still* needs to be set (*after* the jar
-# argument), because the C4 template vars check for existence of this variable
-# and if it is not set, reference paths in the internet.
-
-let
-  c4-lib = fetchzip {
-    url = "https://github.com/plantuml-stdlib/C4-PlantUML/archive/refs/tags/v2.10.0.zip";
-    hash = "sha256-p9Njb7VauXVf6yOBDQrO9mS+za9NntFUCK5tig0mH3U=";
-  };
-
-  sprites = fetchzip {
-    url = "https://github.com/tupadr3/plantuml-icon-font-sprites/archive/refs/tags/v3.0.0.zip";
-    hash = "sha256-I/cR1VPR7aKyTZF9X/4GkgcxV9+sLgNpTZugvCy0Dvs=";
-  };
-
-  # In order to pre-fix the plantuml.jar parameter with the argument
-  # -Dplantuml.include.path=..., we post-fix the java command using a wrapper.
-  # This way the plantuml derivation can remain unchanged.
-  plantumlWithExtraPath =
-    let
-      plantumlIncludePath = lib.concatStringsSep ":" [
-        c4-lib
-        sprites
-      ];
-      includeFlag = "-Dplantuml.include.path=${lib.escapeShellArg plantumlIncludePath}";
-      postFixedJre = runCommand "jre-postfixed" { nativeBuildInputs = [ makeWrapper ]; } ''
-        mkdir -p $out/bin
-
-        makeWrapper ${jre}/bin/java $out/bin/java \
-          --add-flags ${lib.escapeShellArg includeFlag}
-      '';
-    in
-    plantuml.override { jre = postFixedJre; };
-in
-
-stdenv.mkDerivation {
-  pname = "plantuml-c4";
-  version = "2.10.0";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildCommand = ''
-    mkdir -p $out/bin
-
-    makeWrapper ${plantumlWithExtraPath}/bin/plantuml $out/bin/plantuml \
-      --add-flags "-DRELATIVE_INCLUDE=\"${c4-lib}\""
-
-    $out/bin/plantuml -help
-  '';
-
-  passthru.tests.example-c4-diagram =
-    runCommand "c4-plantuml-sample.png" { nativeBuildInputs = [ plantuml-c4 ]; }
-      ''
-        sed 's/https:.*\///' "${c4-lib}/samples/C4_Context Diagram Sample - enterprise.puml" > sample.puml
-        plantuml sample.puml -o $out
-
-        sed 's/!include ..\//!include /' ${sprites}/examples/complex-example.puml > sprites.puml
-        plantuml sprites.puml -o $out
-      '';
-
-  meta = {
-    description = "PlantUML bundled with C4-Plantuml and plantuml sprites library";
-    mainProgram = "plantuml";
-    homepage = "https://github.com/plantuml-stdlib/C4-PlantUML";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      tfc
-      anthonyroussel
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ef78b5a7f09..378cf97aac17 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2248,6 +2248,7 @@ mapAliases {
   plano-theme = throw "'plano-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   plant-it = throw "plant-it backend was discontinued in september 2025"; # Added 2026-01-30
   plant-it-frontend = throw "plant-it-frontend has been presented as being Android-only since the server-side was discontinued in september 2025"; # Added 2026-01-30
+  plantuml-c4 = throw "'plantuml-c4' has been removed, as 'plantuml' already ships C4 in its stdlib: use '!include <C4/...>'"; # Added 2026-11-30
   plasma-applet-volumewin7mixer = throw "'plasma-applet-volumewin7mixer' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   plasma-theme-switcher = throw "'plasma-theme-switcher' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   plata-theme = throw "'plata-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
