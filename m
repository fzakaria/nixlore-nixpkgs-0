From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp-bin: drop
Date: Fri, 04 Dec 2026 21:17:42 +0000
Message-ID: <597662.patch.d8925b826b25@nixpkgs.nixlore.dev>
In-Reply-To: <597662@nixpkgs.nixlore.dev>
References: <597662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597662/commits/d8925b826b2547b9e972bf810591c67bf4bbd63a
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aed803369ae808b62f8c0376083abd45201bd3c2)
---
 .../fl/floorp-bin-unwrapped/package.nix       | 139 ------------------
 .../fl/floorp-bin-unwrapped/sources.json      |  21 ---
 .../by-name/fl/floorp-bin-unwrapped/update.sh |  44 ------
 pkgs/top-level/aliases.nix                    |   6 +-
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 4 insertions(+), 210 deletions(-)
 delete mode 100644 pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
 delete mode 100755 pkgs/by-name/fl/floorp-bin-unwrapped/update.sh

diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
deleted file mode 100644
index 239e5cbbc80b..000000000000
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
+++ /dev/null
@@ -1,139 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  wrapGAppsHook3,
-  autoPatchelfHook,
-  alsa-lib,
-  curl,
-  dbus-glib,
-  gtk3,
-  libxtst,
-  libva,
-  pciutils,
-  pipewire,
-  adwaita-icon-theme,
-  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
-  undmg,
-  writeText,
-}:
-
-let
-  inherit (lib.importJSON ./sources.json) version sources;
-
-  binaryName = "floorp";
-  policies = {
-    DisableAppUpdate = true;
-  };
-
-  policiesJson = writeText "floorp-policies.json" (builtins.toJSON { inherit policies; });
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "floorp-bin-unwrapped";
-  inherit version;
-
-  src = fetchurl {
-    inherit (sources.${stdenv.hostPlatform.system}) url sha256;
-  };
-
-  sourceRoot = lib.optional stdenv.hostPlatform.isDarwin ".";
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    autoPatchelfHook
-    patchelfUnstable
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    undmg
-  ];
-
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    gtk3
-    adwaita-icon-theme
-    alsa-lib
-    dbus-glib
-    libxtst
-  ];
-
-  runtimeDependencies = [
-    curl
-    pciutils
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libva.out
-  ];
-
-  appendRunpaths = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    "${pipewire}/lib"
-  ];
-
-  # Firefox uses "relrhack" to manually process relocations from a fixed offset
-  patchelfFlags = [ "--no-clobber-old-sections" ];
-
-  # don't break code signing
-  dontFixup = stdenv.hostPlatform.isDarwin;
-
-  installPhase = ''
-    runHook preInstall
-  ''
-  + (
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        # it's disabled, so remove these unused files
-        rm -v \
-          Floorp.app/Contents/Resources/updater.ini \
-          Floorp.app/Contents/Library/LaunchServices/org.mozilla.updater
-        rm -rvf Floorp.app/Contents/MacOS/updater.app
-
-        mkdir -p $out/Applications
-        mv Floorp.app $out/Applications/
-      ''
-    else
-      ''
-        # it's disabled, so remove these unused files
-        rm -v updater icons/updater.png updater.ini update-settings.ini
-
-        mkdir -p "$prefix/lib" "$prefix/bin"
-        cp -r . "$prefix/lib/floorp-bin-${finalAttrs.version}"
-        ln -s "$prefix/lib/floorp-bin-${finalAttrs.version}/floorp" "$out/bin/${binaryName}"
-
-        # See: https://github.com/mozilla/policy-templates/blob/master/README.md
-        mkdir -p "$out/lib/floorp-bin-${finalAttrs.version}/distribution";
-        ln -s ${policiesJson} "$out/lib/floorp-bin-${finalAttrs.version}/distribution/policies.json";
-      ''
-  )
-  + ''
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit binaryName;
-    applicationName = "Floorp";
-    libName = "floorp-bin-${finalAttrs.version}";
-    ffmpegSupport = true;
-    gssSupport = true;
-    gtk3 = gtk3;
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    changelog = "https://blog.floorp.app/en/release/${finalAttrs.version}/";
-    description = "Fork of Firefox that seeks balance between versatility, privacy and web openness";
-    homepage = "https://floorp.app/";
-    # https://github.com/Floorp-Projects/Floorp#-floorp-license-notices-
-    license = with lib.licenses; [
-      mpl20
-      mit
-    ];
-    platforms = builtins.attrNames sources;
-    hydraPlatforms = [ ];
-    maintainers = with lib.maintainers; [
-      christoph-heiss
-    ];
-    mainProgram = "floorp";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json b/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
deleted file mode 100644
index 04f90d8b42ea..000000000000
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  "version": "12.21.1",
-  "sources": {
-    "aarch64-linux": {
-      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.1/floorp-linux-aarch64.tar.xz",
-      "sha256": "e199206a5bc662dbfa05e0abeda1ad3a8d256681950b91ccef1e397a30bb46dc"
-    },
-    "x86_64-linux": {
-      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.1/floorp-linux-x86_64.tar.xz",
-      "sha256": "7dcedcbfef747819153b0b9c541a9c1f4f4965b0720f16d5d237d39b0c30d613"
-    },
-    "aarch64-darwin": {
-      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.1/floorp-macOS-universal.dmg",
-      "sha256": "e3520c1f553319ff704a821cbcc72dae49e544459843ba2e8fadaff8ce370629"
-    },
-    "x86_64-darwin": {
-      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.21.1/floorp-macOS-universal.dmg",
-      "sha256": "e3520c1f553319ff704a821cbcc72dae49e544459843ba2e8fadaff8ce370629"
-    }
-  }
-}
diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh b/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
deleted file mode 100755
index 3d0b87d688f2..000000000000
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
+++ /dev/null
@@ -1,44 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq gnused gawk
-
-set -e
-
-dirname="$(dirname "$0")"
-currentVersion=$(nix eval --raw -f . floorp-bin-unwrapped.version)
-
-owner=Floorp-Projects
-repo=Floorp
-
-release=$(curl -s "https://api.github.com/repos/$owner/$repo/releases/latest")
-
-latestTag=$(jq -r ".tag_name" <<<"$release")
-latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "Floorp is up-to-date: ${currentVersion}"
-    exit 0
-fi
-
-jq '
-  {
-    version: .tag_name[1:],
-    sources: (
-      .assets
-      | map(
-          select(.name | (endswith(".tar.xz") or endswith(".dmg")))
-            | {url: .browser_download_url, sha256: (.digest | split(":").[1])}
-        )
-      | map(
-          if .url | contains("linux-aarch64") then
-            {key: "aarch64-linux", value: .}
-          elif .url | contains("linux-x86_64") then
-            {key: "x86_64-linux", value: .}
-          elif .url | contains("macOS-universal") then
-            [{key: "aarch64-darwin", value: .}, {key: "x86_64-darwin", value: .}]
-          else null end
-        )
-      | flatten
-      | from_entries
-    )
-  }
-' <<<"$release" > "$dirname/sources.json"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 91cc5ab3ce17..a5eab7e86600 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -740,8 +740,10 @@ mapAliases {
   flatbuffers_2_0 = throw "'flatbuffers_2_0' has been renamed to/replaced by 'flatbuffers'"; # Converted to throw 2025-10-27
   flattenReferencesGraph = warnAlias "'flattenReferencesGraph' has been renamed to 'flatten-references-graph'" flatten-references-graph; # Added 2026-02-08
   flint3 = flint; # Added 2025-09-21
-  floorp = throw "floorp has been replaced with floorp-bin, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
-  floorp-unwrapped = throw "floorp-unwrapped has been replaced with floorp-bin-unwrapped, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
+  floorp = throw "'floorp' has been removed, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
+  floorp-bin = throw "'floorp-bin' has been removed due to limited maintainer capacity to keep up with updates, as well as no committer being listed as maintainer."; # Added 2026-11-27
+  floorp-bin-unwrapped = throw "'floorp-bin-unwrapped' has been removed due to limited maintainer capacity to keep up with updates, as well as no committer being listed as maintainer."; # Added 2026-11-27
+  floorp-unwrapped = throw "'floorp-unwrapped' has been removed, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
   flow-editor = throw "'flow-editor' has been renamed to/replaced by 'flow-control'"; # Converted to throw 2025-10-27
   fltk13 = warnAlias "'fltk13' has been renamed to 'fltk_1_3'" fltk_1_3; # Added 2026-01-14
   fltk13-minimal = warnAlias "'fltk13-minimal' has been renamed to 'fltk_1_3-minimal'" fltk_1_3-minimal; # Added 2026-01-14
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b942cd0bfbed..ff7ad1e88c30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9127,10 +9127,6 @@ with pkgs;
     ];
   };
 
-  floorp-bin = wrapFirefox floorp-bin-unwrapped {
-    pname = "floorp-bin";
-  };
-
   inherit
     ({
       freeoffice = callPackage ../applications/office/softmaker/freeoffice.nix { };
