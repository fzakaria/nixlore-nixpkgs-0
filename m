From: "DeeKahy" <lennart.diego.kahn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Fri, 14 Aug 2026 23:29:43 +0000
Message-ID: <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
In-Reply-To: <552820@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820/commits/1b95f1120af2651e7451dacd3a5c5c6083c88223
X-GitHub-Login: DeeKahy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the Fluxer canary desktop client (Electron, distributed as an
AppImage) with appimageTools.wrapType2.

Upstream serves release metadata containing the version and a matching
sha256, so passthru.updateScript resolves the hash directly. The versioned
download path is pinned rather than the /latest/ alias, and points at
pkgs.fluxer.com, where the older api.canary.fluxer.app routes now redirect.

The x86_64 and aarch64 AppImages are published from the same build and
share a version, so one sources attrset keyed by system covers both.

FLUXER_DISABLE_DESKTOP_FILE=1 is set in the FHS profile. Without it the app
writes its own desktop entry on launch with Exec pointing at the extracted
AppImage contents, which have no FHS environment and cannot run. That entry
shadows the one installed here. Upstream provides this opt-out for packagers
and still registers the fluxer:// protocol handler when it is set.

Electron dlopens libnotify, libappindicator and speechd-minimal at runtime,
so they are added to the FHS environment. libva is added as libva.out: its
default output is dev, so a bare libva installs headers and no libva.so.2,
and Chromium's VA-API probe for hardware video decode then fails exactly as
it would with nothing listed. The VA-API driver itself comes from the host
graphics stack, which the FHS environment already bind-mounts.

The desktop entry shipped in the AppImage hardcodes an /opt path in its two
Desktop Action blocks, so those Exec lines are rewritten alongside the main
one. Upstream ships a single 1024x1024 icon, a size hicolor's index does not
list, so some launchers never find it; the original is installed as-is and
scaled down into the standard sizes alongside it.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/fl/fluxer-canary-bin/package.nix | 104 ++++++++++++++++++
 pkgs/by-name/fl/fluxer-canary-bin/update.sh   |  16 +++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/fl/fluxer-canary-bin/package.nix
 create mode 100755 pkgs/by-name/fl/fluxer-canary-bin/update.sh

diff --git a/pkgs/by-name/fl/fluxer-canary-bin/package.nix b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
new file mode 100644
index 000000000000..c02c45b042df
--- /dev/null
+++ b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+  imagemagick,
+}:
+
+let
+  pname = "fluxer-canary-bin";
+  version = "2026.1113.44516";
+
+  sources = {
+    x86_64-linux = {
+      arch = "x64";
+      hash = "sha256-Y779nmtqoTr4U5qoMT8u9EGqiSFFJVxO9WNWSmLuVrg=";
+    };
+    aarch64-linux = {
+      arch = "arm64";
+      hash = "sha256-+Y3uppMEjf8cMND5z/nKv1EcYa6MSAfsKGVhOjFbO6Q=";
+    };
+  };
+
+  # Deliberately falls back rather than throwing: a throw here would also break
+  # evaluation on unsupported platforms. See nixpkgs#542642.
+  source = sources.${stdenv.hostPlatform.system} or sources.x86_64-linux;
+
+  src = fetchurl {
+    name = "${pname}-${version}.AppImage";
+    url = "https://pkgs.fluxer.com/desktop/canary/linux/${source.arch}/${version}/appimage";
+    inherit (source) hash;
+  };
+
+  # The AppImage is still built under upstream's canary branding, so everything
+  # inside it - the binary, the icon, the desktop entry's basename and its
+  # Icon= key - is named this regardless of what the package is called.
+  upstreamName = "fluxer-canary";
+  desktopName = "app.fluxer.FluxerDesktopCanary";
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  # Build-time only: used by extraInstallCommands to rescale the icon.
+  nativeBuildInputs = [ imagemagick ];
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      # Electron dlopens these at runtime; they are not in appimageTools'
+      # default environment.
+      libnotify # desktop notifications
+      libappindicator # tray icon
+      speechd-minimal # Chromium text-to-speech
+
+      libva.out
+    ];
+
+  profile = ''
+    export FLUXER_DISABLE_DESKTOP_FILE=1
+  '';
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/${desktopName}.desktop -t $out/share/applications
+
+    substituteInPlace $out/share/applications/${desktopName}.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}' \
+      --replace-fail '"/opt/${upstreamName}/${upstreamName}"' '${pname}'
+
+    # Upstream ships a single 1024x1024 icon, which is not a size hicolor's
+    # index lists, so some launchers fail to find it. Keep the original and
+    # scale it down into the standard sizes.
+    install -Dm444 \
+      ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/${upstreamName}.png \
+      $out/share/icons/hicolor/1024x1024/apps/${upstreamName}.png
+
+    for size in 16 24 32 48 64 128 256 512; do
+      dir=$out/share/icons/hicolor/''${size}x''${size}/apps
+      mkdir -p "$dir"
+      magick \
+        ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/${upstreamName}.png \
+        -resize ''${size}x''${size} "$dir/${upstreamName}.png"
+    done
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Free and open source instant messaging and VoIP chat app (canary channel)";
+    longDescription = ''
+      Fluxer is a self-hostable chat platform with messaging, voice, video and
+      communities. This packages the canary channel, which receives frequent
+      pre-release builds.
+    '';
+    homepage = "https://fluxer.app";
+    downloadPage = "https://canary.fluxer.app/download";
+    changelog = "https://fluxer.app/blog";
+    license = lib.licenses.agpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ deekahy ];
+    platforms = lib.attrNames sources;
+    mainProgram = pname;
+  };
+}
diff --git a/pkgs/by-name/fl/fluxer-canary-bin/update.sh b/pkgs/by-name/fl/fluxer-canary-bin/update.sh
new file mode 100755
index 000000000000..7a380ceb2c53
--- /dev/null
+++ b/pkgs/by-name/fl/fluxer-canary-bin/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts nix
+set -euo pipefail
+
+while read -r system arch; do
+  latest=$(curl -sSfL "https://pkgs.fluxer.com/desktop/canary/linux/$arch/latest.json")
+
+  version=$(jq -r '.version' <<<"$latest")
+  hash=$(nix hash convert --hash-algo sha256 --to sri "$(jq -r '.files.appimage.sha256' <<<"$latest")")
+
+  update-source-version fluxer-canary-bin "$version" "$hash" \
+    --system="$system" --ignore-same-version
+done <<'SYSTEMS'
+x86_64-linux x64
+aarch64-linux arm64
+SYSTEMS
