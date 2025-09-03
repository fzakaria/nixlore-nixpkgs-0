From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] floorp-bin: init at 12.1.4
Date: Wed, 03 Sep 2025 21:50:04 +0000
Message-ID: <439994.patch.02794ad4d56a@nixpkgs.nixlore.dev>
In-Reply-To: <439994@nixpkgs.nixlore.dev>
References: <439994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439994/commits/02794ad4d56af7586773b1e022f6cc3714ea311b
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #438494.
Fixes #431292.

It's a -bin variant of floorp, which previously we built from source.
Upstream became pretty much unfeasible to build from source starting
with the 12.x release line, so let's replace it with a `-bin` variant.

Long-term this makes it also a lot easier on maintenance and Hydra,
both resource and time-wise.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 .../fl/floorp-bin-unwrapped/package.nix       | 139 ++++++++++++++++++
 .../fl/floorp-bin-unwrapped/sources.json      |  21 +++
 .../by-name/fl/floorp-bin-unwrapped/update.sh |  44 ++++++
 pkgs/by-name/fl/floorp-bin/package.nix        |   8 +
 4 files changed, 212 insertions(+)
 create mode 100644 pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
 create mode 100644 pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
 create mode 100755 pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
 create mode 100644 pkgs/by-name/fl/floorp-bin/package.nix

diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
new file mode 100644
index 000000000000..10514ec51d32
--- /dev/null
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  wrapGAppsHook3,
+  autoPatchelfHook,
+  alsa-lib,
+  curl,
+  dbus-glib,
+  gtk3,
+  libXtst,
+  libva,
+  pciutils,
+  pipewire,
+  adwaita-icon-theme,
+  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
+  undmg,
+  writeText,
+}:
+
+let
+  inherit (lib.importJSON ./sources.json) version sources;
+
+  binaryName = "floorp";
+  policies = {
+    DisableAppUpdate = true;
+  };
+
+  policiesJson = writeText "floorp-policies.json" (builtins.toJSON { inherit policies; });
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "floorp-bin-unwrapped";
+  inherit version;
+
+  src = fetchurl {
+    inherit (sources.${stdenv.hostPlatform.system}) url sha256;
+  };
+
+  sourceRoot = lib.optional stdenv.hostPlatform.isDarwin ".";
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    autoPatchelfHook
+    patchelfUnstable
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    undmg
+  ];
+
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    gtk3
+    adwaita-icon-theme
+    alsa-lib
+    dbus-glib
+    libXtst
+  ];
+
+  runtimeDependencies = [
+    curl
+    pciutils
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libva.out
+  ];
+
+  appendRunpaths = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "${pipewire}/lib"
+  ];
+
+  # Firefox uses "relrhack" to manually process relocations from a fixed offset
+  patchelfFlags = [ "--no-clobber-old-sections" ];
+
+  # don't break code signing
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + (
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        # it's disabled, so remove these unused files
+        rm -v \
+          Floorp.app/Contents/Resources/updater.ini \
+          Floorp.app/Contents/Library/LaunchServices/org.mozilla.updater
+        rm -rvf Floorp.app/Contents/MacOS/updater.app
+
+        mkdir -p $out/Applications
+        mv Floorp.app $out/Applications/
+      ''
+    else
+      ''
+        # it's disabled, so remove these unused files
+        rm -v updater icons/updater.png updater.ini update-settings.ini
+
+        mkdir -p "$prefix/lib" "$prefix/bin"
+        cp -r . "$prefix/lib/floorp-bin-${finalAttrs.version}"
+        ln -s "$prefix/lib/floorp-bin-${finalAttrs.version}/floorp" "$out/bin/${binaryName}"
+
+        # See: https://github.com/mozilla/policy-templates/blob/master/README.md
+        mkdir -p "$out/lib/floorp-bin-${finalAttrs.version}/distribution";
+        ln -s ${policiesJson} "$out/lib/floorp-bin-${finalAttrs.version}/distribution/policies.json";
+      ''
+  )
+  + ''
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit binaryName;
+    applicationName = "Floorp";
+    libName = "floorp-bin-${finalAttrs.version}";
+    ffmpegSupport = true;
+    gssSupport = true;
+    gtk3 = gtk3;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    changelog = "https://blog.floorp.app/en/release/${finalAttrs.version}.html";
+    description = "Fork of Firefox that seeks balance between versatility, privacy and web openness";
+    homepage = "https://floorp.app/";
+    # https://github.com/Floorp-Projects/Floorp#-floorp-license-notices-
+    license = with lib.licenses; [
+      mpl20
+      mit
+    ];
+    platforms = builtins.attrNames sources;
+    hydraPlatforms = [ ];
+    maintainers = with lib.maintainers; [
+      christoph-heiss
+    ];
+    mainProgram = "floorp";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json b/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
new file mode 100644
index 000000000000..1d0457e61e1c
--- /dev/null
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
@@ -0,0 +1,21 @@
+{
+  "version": "12.1.4",
+  "sources": {
+    "aarch64-linux": {
+      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.1.4/floorp-linux-aarch64.tar.xz",
+      "sha256": "3221bc1299edacf061f0c66a3543532fd67ef0b7f998f4c41b4c7f062f79685b"
+    },
+    "x86_64-linux": {
+      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.1.4/floorp-linux-amd64.tar.xz",
+      "sha256": "86a5d86a52f3778ca3d3b7b250c3e36820ab792232e8dd8cd4482586e9c1f2f1"
+    },
+    "aarch64-darwin": {
+      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.1.4/floorp-macOS-universal.dmg",
+      "sha256": "482723722b6bab68ce5353d49502b1db6d3d43d3f918de273ef8de77c5d7f03a"
+    },
+    "x86_64-darwin": {
+      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.1.4/floorp-macOS-universal.dmg",
+      "sha256": "482723722b6bab68ce5353d49502b1db6d3d43d3f918de273ef8de77c5d7f03a"
+    }
+  }
+}
diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh b/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
new file mode 100755
index 000000000000..5be8138e7af5
--- /dev/null
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
@@ -0,0 +1,44 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused gawk
+
+set -e
+
+dirname="$(dirname "$0")"
+currentVersion=$(nix eval --raw -f . floorp-bin-unwrapped.version)
+
+owner=Floorp-Projects
+repo=Floorp
+
+release=$(curl -s "https://api.github.com/repos/$owner/$repo/releases/latest")
+
+latestTag=$(jq -r ".tag_name" <<<"$release")
+latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "Floorp is up-to-date: ${currentVersion}"
+    exit 0
+fi
+
+jq '
+  {
+    version: .tag_name[1:],
+    sources: (
+      .assets
+      | map(
+          select(.name | (endswith(".tar.xz") or endswith(".dmg")))
+            | {url: .browser_download_url, sha256: (.digest | split(":").[1])}
+        )
+      | map(
+          if .url | contains("linux-aarch64") then
+            {key: "aarch64-linux", value: .}
+          elif .url | contains("linux-amd64") then
+            {key: "x86_64-linux", value: .}
+          elif .url | contains("macOS-universal") then
+            [{key: "aarch64-darwin", value: .}, {key: "x86_64-darwin", value: .}]
+          else null end
+        )
+      | flatten
+      | from_entries
+    )
+  }
+' <<<"$release" > "$dirname/sources.json"
diff --git a/pkgs/by-name/fl/floorp-bin/package.nix b/pkgs/by-name/fl/floorp-bin/package.nix
new file mode 100644
index 000000000000..0928354e1a39
--- /dev/null
+++ b/pkgs/by-name/fl/floorp-bin/package.nix
@@ -0,0 +1,8 @@
+{
+  wrapFirefox,
+  floorp-bin-unwrapped,
+}:
+
+wrapFirefox floorp-bin-unwrapped {
+  pname = "floorp-bin";
+}
