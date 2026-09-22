From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soloist: init at 1.3.9
Date: Tue, 22 Sep 2026 14:02:10 +0000
Message-ID: <565860.patch.ba6cfd01a05b@nixpkgs.nixlore.dev>
In-Reply-To: <565860@nixpkgs.nixlore.dev>
References: <565860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565860/commits/ba6cfd01a05bbc3e5467d6011b639ace16ae02bd
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   6 +-
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/audio/soloist.nix      | 220 ++++++++++++++++++
 pkgs/by-name/so/soloist/package.nix           |  84 +++++++
 pkgs/by-name/so/soloist/update.sh             |  99 ++++++++
 5 files changed, 408 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/audio/soloist.nix
 create mode 100644 pkgs/by-name/so/soloist/package.nix
 create mode 100755 pkgs/by-name/so/soloist/update.sh

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ba0ca252488e..284de5d3e13c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -162,6 +162,8 @@
 
 - [ollaya](https://ollaya.dev), a server for local decision models, with an Ollama-style CLI and a TypeSafe-compatible API. Available as [services.ollaya](#opt-services.ollaya.enable).
 
+- [Spotify Soloist](https://developer.spotify.com/documentation/soloist), a headless Spotify Connect client. Available as [services.soloist](#opt-services.soloist.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
@@ -348,9 +350,9 @@
 
 - `services.pdfding` has been updated to support pdfding version 1.14.0. The automated backup functionality `services.pdfding.backup` option has been removed.
 
-- `sing-box` has been updated to 1.14.0, which has removed some deprecated options.  See [upstream documentation](https://sing-box.sagernet.org/migration/) for details and migration options.
+- `sing-box` has been updated to 1.14.0, which has removed some deprecated options. See [upstream documentation](https://sing-box.sagernet.org/migration/) for details and migration options.
 
-- `services.pfix-srsd` and the supporting `pfixtools` package have been removed, as the project is dormant and does not support pcre2.  `services.postsrsd` is the recommended replacement for Sender Rewriting Scheme support with Postfix.
+- `services.pfix-srsd` and the supporting `pfixtools` package have been removed, as the project is dormant and does not support pcre2. `services.postsrsd` is the recommended replacement for Sender Rewriting Scheme support with Postfix.
 
 - `services.quake3-server.port` has been removed in favor of the structured [](#opt-services.quake3-server.settings.net_port) option. Use `services.quake3-server.settings.net_port` to set any custom UDP port directly.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 03cfc4033540..df184e2caec5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -472,6 +472,7 @@
   ./services/audio/roon-server.nix
   ./services/audio/slimserver.nix
   ./services/audio/snapserver.nix
+  ./services/audio/soloist.nix
   ./services/audio/spotifyd.nix
   ./services/audio/squeezelite.nix
   ./services/audio/tts.nix
diff --git a/nixos/modules/services/audio/soloist.nix b/nixos/modules/services/audio/soloist.nix
new file mode 100644
index 000000000000..a0a4d596436f
--- /dev/null
+++ b/nixos/modules/services/audio/soloist.nix
@@ -0,0 +1,220 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.soloist;
+
+  args = [
+    "--device-name"
+    cfg.deviceName
+  ]
+  ++ lib.optionals (cfg.cacheSize != null) [
+    "--cache-size"
+    (toString cfg.cacheSize)
+  ]
+  ++ lib.optionals (cfg.initialVolume != null) [
+    "--initial-volume"
+    (toString cfg.initialVolume)
+  ]
+  ++ lib.optionals (cfg.pipewireDevice != null) [
+    "--pipewire-device"
+    cfg.pipewireDevice
+  ]
+  ++ lib.optionals (cfg.websocketAddress != null) [
+    "--ws"
+    cfg.websocketAddress
+  ]
+  ++ lib.optional cfg.verbose "--verbose"
+  ++ cfg.extraArgs;
+in
+{
+  options.services.soloist = {
+    enable = lib.mkEnableOption "Spotify Soloist, a headless Spotify Connect client";
+
+    package = lib.mkPackageOption pkgs "soloist" { };
+
+    deviceName = lib.mkOption {
+      type = lib.types.nonEmptyStr;
+      default = config.networking.hostName;
+      defaultText = lib.literalExpression "config.networking.hostName";
+      description = ''
+        Name advertised to Spotify Connect controllers on the local network.
+        Select this name in the Spotify app to start playback on this device.
+      '';
+    };
+
+    apiKeyFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/soloist-api-key";
+      description = ''
+        File containing the Spotify Soloist API key.
+
+        Generate one from the [Spotify for Developers dashboard](https://developer.spotify.com/dashboard/soloist).
+      '';
+    };
+
+    initialVolume = lib.mkOption {
+      type = lib.types.nullOr (lib.types.ints.between 0 100);
+      default = null;
+      example = 40;
+      description = ''
+        Initial volume from 0 to 100.
+      '';
+    };
+
+    pipewireDevice = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "alsa_output.usb-foobar-00.analog-stereo";
+      description = ''
+        Route audio to a specific PipeWire node name or ID instead of the
+        system's default audio output.
+      '';
+    };
+
+    cacheSize = lib.mkOption {
+      type = lib.types.nullOr lib.types.ints.unsigned;
+      default = null;
+      example = 500;
+      description = ''
+        Maximum playback cache size in MB. Use 0 for no limit (the default
+        when unset). Values must be 0 or at least 100.
+      '';
+    };
+
+    websocketAddress = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "127.0.0.1:0";
+      description = ''
+        Address and port (`ADDR:PORT`) to enable the local WebSocket API on.
+        Use port 0 to let the operating system choose a free port.
+        If unset, the WebSocket API stays disabled.
+      '';
+    };
+
+    verbose = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Enable verbose logging.
+      '';
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "--verbose" ];
+      description = ''
+        Extra command-line arguments to pass to `soloist`.
+        See <https://developer.spotify.com/documentation/soloist/reference/command-line>.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.apiKeyFile != null;
+        message = "services.soloist.apiKeyFile must be set to a file containing your Spotify Soloist API key (generate one at https://developer.spotify.com/dashboard/soloist).";
+      }
+      {
+        assertion = cfg.cacheSize == null || cfg.cacheSize == 0 || cfg.cacheSize >= 100;
+        message = "services.soloist.cacheSize must be 0 (no limit) or at least 100 (MB).";
+      }
+      {
+        assertion = config.services.pipewire.enable && config.services.pipewire.systemWide;
+        message = ''
+          services.soloist needs system-wide PipeWire: set
+          `services.pipewire.enable = true` and
+          `services.pipewire.systemWide = true`. Soloist has no ALSA backend.
+        '';
+      }
+    ];
+
+    systemd.services.soloist = {
+      description = "Spotify Soloist headless Spotify Connect client";
+      documentation = [ "https://developer.spotify.com/documentation/soloist" ];
+
+      after = [
+        "network-online.target"
+        "sound.target"
+        "pipewire.service"
+      ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      script = ''
+        apiKey="$(cat "$CREDENTIALS_DIRECTORY/soloist-api-key")"
+        exec ${lib.getExe cfg.package} \
+          --api-key "$apiKey" \
+          --data-dir "$STATE_DIRECTORY" \
+          --cache-dir "$CACHE_DIRECTORY" \
+          ${lib.escapeShellArgs args}
+      '';
+
+      serviceConfig = {
+        DynamicUser = true;
+        User = "soloist";
+        Group = "soloist";
+        SupplementaryGroups = [
+          "audio"
+          "pipewire"
+        ];
+
+        StateDirectory = "soloist";
+        StateDirectoryMode = "0700";
+        CacheDirectory = "soloist";
+        CacheDirectoryMode = "0700";
+
+        LoadCredential = lib.optional (cfg.apiKeyFile != null) "soloist-api-key:${cfg.apiKeyFile}";
+
+        Restart = "always";
+        RestartSec = "5s";
+
+        CapabilityBoundingSet = "";
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "ptrace"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.maintainers = pkgs.soloist.meta.maintainers;
+}
diff --git a/pkgs/by-name/so/soloist/package.nix b/pkgs/by-name/so/soloist/package.nix
new file mode 100644
index 000000000000..f77e09dfabda
--- /dev/null
+++ b/pkgs/by-name/so/soloist/package.nix
@@ -0,0 +1,84 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  libpulseaudio,
+  makeWrapper,
+  pipewire,
+  stdenv,
+  versionCheckHook,
+}:
+
+let
+  # Spotify serves every build under stable (unversioned) archive URLs and
+  # deletes builds 90 days after their build date, so pin immutable Wayback
+  # Machine snapshots; update.sh mints fresh ones on update.
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://web.archive.org/web/20261015152245id_/https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
+      hash = "sha256-/4XIdw5zvoVjQ4pHkpNIAJvfDPxhdFhBJMFGSjljijU=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://web.archive.org/web/20261015152256id_/https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";
+      hash = "sha256-2r/48K1cH0MtYS4K2myKUBBFKt4MxhF4+1woTc64VAI=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "soloist";
+  version = "1.3.9";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 soloist $out/bin/soloist
+    install -Dm644 CHANGELOG.md $out/share/doc/soloist/CHANGELOG.md
+    install -Dm644 THIRD_PARTY_LICENSES.txt $out/share/licenses/soloist/THIRD_PARTY_LICENSES.txt
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/soloist \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          pipewire
+          libpulseaudio
+        ]
+      }"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Headless Spotify Connect client for Linux";
+    homepage = "https://developer.spotify.com/documentation/soloist";
+    downloadPage = "https://developer.spotify.com/documentation/soloist/reference/downloads-and-updates";
+    license = lib.licenses.unfree;
+    mainProgram = "soloist";
+    maintainers = with lib.maintainers; [ tlvince ];
+    platforms = builtins.attrNames sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/so/soloist/update.sh b/pkgs/by-name/so/soloist/update.sh
new file mode 100755
index 000000000000..ff22c44de333
--- /dev/null
+++ b/pkgs/by-name/so/soloist/update.sh
@@ -0,0 +1,99 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts coreutils curl git gnused gnutar nix
+set -euo pipefail
+
+# Spotify only publishes rolling (unversioned) Soloist archives, so package.nix
+# pins Wayback Machine snapshots of them. The upstream version is read from the
+# live archive first, so runs with nothing to do make no archival requests;
+# updating mints fresh snapshots and pins the snapshot bytes that were hashed.
+# https://developer.spotify.com/documentation/soloist/reference/downloads-and-updates
+
+cd "$(git rev-parse --show-toplevel)"
+
+nixFile="pkgs/by-name/so/soloist/package.nix"
+
+declare -A archives=(
+  [x86_64-linux]=soloist_release_x86_64.tar.gz
+  [aarch64-linux]=soloist_release_arm64.tar.gz
+)
+
+workdir="$(mktemp -d)"
+trap 'rm -rf "$workdir"' EXIT
+
+declare -A snapshots=()
+declare -A hashes=()
+declare -A releases=()
+
+currentVersion="$(sed -nE 's/^[[:space:]]*version = "([0-9.]+)".*/\1/p' "$nixFile" | head -n 1)"
+if [[ -z "$currentVersion" ]]; then
+  echo "update.sh: could not parse the current version from $nixFile" >&2
+  exit 1
+fi
+
+fetchArchive() {
+  local system="$1" url="$2"
+  local archive="${archives[$system]}"
+  local tarball="$workdir/$archive"
+  local dir="$workdir/$system"
+  local release
+
+  echo "Downloading $archive..." >&2
+  curl --fail --silent --show-error --location \
+    --output "$tarball" "$url"
+  hashes[$system]="$(nix hash file --type sha256 --sri "$tarball")"
+
+  mkdir -p "$dir"
+  tar -xzf "$tarball" -C "$dir"
+
+  release="$(sed -nE 's/^## Release v([0-9.]+).*/\1/p' "$dir/CHANGELOG.md" | head -n 1)"
+  if [[ -z "$release" ]]; then
+    echo "update.sh: could not parse a release version from $archive's CHANGELOG.md" >&2
+    exit 1
+  fi
+  releases[$system]="$release"
+}
+
+snapshotArchive() {
+  local rollingUrl="$1"
+  local snapshotUrl
+
+  echo "Archiving $rollingUrl into the Wayback Machine..." >&2
+  snapshotUrl="$(curl --fail --silent --show-error --location \
+    --retry 5 --retry-delay 30 --retry-all-errors --retry-max-time 600 \
+    --max-time 600 --output /dev/null --write-out '%{url_effective}' \
+    "https://web.archive.org/save/$rollingUrl")"
+  case "$snapshotUrl" in
+    https://web.archive.org/web/*) : ;;
+    *)
+      echo "update.sh: unexpected Wayback Machine response: '$snapshotUrl'" >&2
+      exit 1
+      ;;
+  esac
+  snapshotUrl="$(printf '%s' "$snapshotUrl" | sed -E 's|(https://web.archive.org/web/[0-9]+)/|\1id_/|')"
+  echo "Snapshot: $snapshotUrl" >&2
+  echo "$snapshotUrl"
+}
+
+fetchArchive x86_64-linux "https://soloist-builds.spotifycdn.com/${archives[x86_64-linux]}"
+
+version="${releases[x86_64-linux]}"
+if [[ "$version" == "$currentVersion" ]]; then
+  echo "Soloist is already up to date at $version"
+  exit 0
+fi
+echo "Upstream release: $version" >&2
+
+for system in x86_64-linux aarch64-linux; do
+  snapshots[$system]="$(snapshotArchive "https://soloist-builds.spotifycdn.com/${archives[$system]}")"
+  fetchArchive "$system" "${snapshots[$system]}"
+  if [[ "${releases[$system]}" != "$version" ]]; then
+    echo "update.sh: $system snapshot is release ${releases[$system]}, expected $version; re-run once upstream is consistent" >&2
+    exit 1
+  fi
+done
+
+for system in x86_64-linux aarch64-linux; do
+  update-source-version soloist "$version" "${hashes[$system]}" "${snapshots[$system]}" --system="$system" --ignore-same-version
+done
+
+echo "Soloist updated to $version"
