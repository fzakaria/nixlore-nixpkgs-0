From: "Tim Zechmeister" <tim.zechmeister03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quest: init at 0.8.7
Date: Fri, 27 Nov 2026 23:01:41 +0000
Message-ID: <594370.patch.ec4f4fd11d10@nixpkgs.nixlore.dev>
In-Reply-To: <594370@nixpkgs.nixlore.dev>
References: <594370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594370/commits/ec4f4fd11d10d46d9c0d873ae85186b6307f4a0d
X-GitHub-Login: zimtechmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-4-neon)
---
 pkgs/by-name/qu/quest/package.nix | 203 ++++++++++++++++++++++++++++++
 pkgs/by-name/qu/quest/update.sh   |  48 +++++++
 2 files changed, 251 insertions(+)
 create mode 100644 pkgs/by-name/qu/quest/package.nix
 create mode 100755 pkgs/by-name/qu/quest/update.sh

diff --git a/pkgs/by-name/qu/quest/package.nix b/pkgs/by-name/qu/quest/package.nix
new file mode 100644
index 000000000000..bc91d6e80d5e
--- /dev/null
+++ b/pkgs/by-name/qu/quest/package.nix
@@ -0,0 +1,203 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  alsa-lib,
+  at-spi2-core,
+  autoPatchelfHook,
+  cairo,
+  cups,
+  dbus,
+  dpkg,
+  expat,
+  glib,
+  gsettings-desktop-schemas,
+  gtk3,
+  libGL,
+  libappindicator,
+  libgbm,
+  libnotify,
+  libpulseaudio,
+  libsecret,
+  libuuid,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  libxscrnsaver,
+  libxtst,
+  makeShellWrapper,
+  makeWrapper,
+  nspr,
+  nss,
+  pango,
+  pipewire,
+  systemdLibs,
+  unzip,
+  vulkan-loader,
+  wayland,
+  wrapGAppsHook3,
+  xdg-utils,
+  commandLineArgs ? "",
+}:
+
+let
+  pname = "quest";
+  version = "0.8.7";
+
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://packages.quest.app/linux/candidates/0.8.7/r3/7abef97a3a4ed4f57eaef6e727906200356148df/Quest-0.8.7-linux-amd64.deb";
+      hash = "sha256-cywkMuzXOdnT4DRYC4zBKHVBs0VDN/xTLu3rlBLJN/c=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/steenfatt/quest-releases/releases/download/v${version}/Quest-${version}-arm64-mac.zip";
+      hash = "sha256-eWwKE4hTcz6lbLOS40YYrng7FWLklau4RuZpmENKC3c=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  dontStrip = true;
+
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      autoPatchelfHook
+      dpkg
+      makeShellWrapper
+      wrapGAppsHook3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      makeWrapper
+      unzip
+    ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    (lib.getLib stdenv.cc.cc)
+    alsa-lib
+    at-spi2-core
+    cairo
+    cups
+    dbus
+    expat
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    libgbm
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    nspr
+    nss
+    pango
+    systemdLibs
+  ];
+
+  # Loaded with dlopen() at runtime, so autoPatchelfHook cannot discover them automatically.
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux (
+    map lib.getLib [
+      libappindicator
+      libnotify
+      libpulseaudio
+      libsecret
+      libuuid
+      libxscrnsaver
+      libxtst
+      pipewire
+      vulkan-loader
+      wayland
+    ]
+  );
+
+  # Bundled ANGLE libraries (libEGL.so, libGLESv2.so) dlopen() system GL, and
+  # the main binary loads bundled shared libraries (such as libffmpeg.so) from $out/lib/quest.
+  appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [
+    "${lib.getLib libGL}/lib"
+    "${placeholder "out"}/lib/quest"
+  ];
+
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
+
+        mkdir -p "$out/Applications/Quest.app" "$out/bin"
+        cp -a . "$out/Applications/Quest.app"
+        makeWrapper "$out/Applications/Quest.app/Contents/MacOS/Quest" "$out/bin/quest" \
+          --add-flags ${lib.escapeShellArg commandLineArgs}
+
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
+
+        mkdir -p "$out/bin" "$out/lib/quest" "$out/share"
+        cp -r opt/Quest/* "$out/lib/quest/"
+        cp -r usr/share/* "$out/share/"
+
+        # Remove distro-specific updater scripts, AppImage launcher, AppArmor profile,
+        # and foreign-architecture PowerSync shared libraries.
+        rm -rf \
+          "$out/lib/quest/AppRun" \
+          "$out/lib/quest/resources/apparmor-profile" \
+          "$out/lib/quest/resources/linux-updater" \
+          "$out/lib/quest/resources/app/node_modules/@powersync/node/lib/libpowersync_aarch64.linux.so" \
+          "$out/lib/quest/resources/app/node_modules/@powersync/node/lib/libpowersync_armv7.linux.so" \
+          "$out/lib/quest/resources/app/node_modules/@powersync/node/lib/libpowersync_riscv64gc.linux.so" \
+          "$out/lib/quest/resources/app/node_modules/@powersync/node/lib/libpowersync_x86.linux.so"
+
+        substituteInPlace "$out/share/applications/me.steenfatt.quest.desktop" \
+          --replace-fail "Exec=/opt/Quest/quest" "Exec=quest"
+
+        runHook postInstall
+      '';
+
+  # Stripping or patching files inside the macOS app bundle would invalidate its code signature.
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  # The wrapper is created manually in postFixup with makeShellWrapper so shell
+  # variables in NIXOS_OZONE_WL flags expand at runtime.
+  dontWrapGApps = stdenv.hostPlatform.isLinux;
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    makeShellWrapper "$out/lib/quest/quest" "$out/bin/quest" \
+      "''${gappsWrapperArgs[@]}" \
+      --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --add-flags ${lib.escapeShellArg commandLineArgs}
+  '';
+
+  passthru = {
+    inherit sources;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Quest-hour accountability tool that connects goals, daily tasks, and focused work";
+    homepage = "https://quest.app";
+    downloadPage = "https://quest.app/download/";
+    changelog = "https://github.com/steenfatt/quest-releases/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ zimtechmeister ];
+    mainProgram = "quest";
+    platforms = lib.attrNames sources;
+  };
+})
diff --git a/pkgs/by-name/qu/quest/update.sh b/pkgs/by-name/qu/quest/update.sh
new file mode 100755
index 000000000000..fc9658276409
--- /dev/null
+++ b/pkgs/by-name/qu/quest/update.sh
@@ -0,0 +1,48 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gawk gnused nix
+# shellcheck shell=bash
+
+set -euo pipefail
+
+repo_root="$(git rev-parse --show-toplevel)"
+pkg_file="$repo_root/pkgs/by-name/qu/quest/package.nix"
+
+stage_json="$(curl -fsSL https://packages.quest.app/linux/repository-stage.json)"
+latest_version="$(jq -r '.version' <<<"$stage_json")"
+current_version="$(sed -n 's/^[[:space:]]*version = "\([^"]*\)";/\1/p' "$pkg_file" | head -n1)"
+
+if [[ "$latest_version" == "$current_version" ]]; then
+  echo "quest is already up-to-date ($current_version)"
+  exit 0
+fi
+
+deb_entry="$(jq -r '.files[] | select(.path | startswith("candidates/") and endswith("-linux-amd64.deb"))' <<<"$stage_json")"
+deb_path="$(jq -r '.path' <<<"$deb_entry")"
+deb_sha256_hex="$(jq -r '.sha256' <<<"$deb_entry")"
+
+if [[ -z "$deb_path" || -z "$deb_sha256_hex" ]]; then
+  echo "Failed to locate Linux amd64 .deb candidate in repository-stage.json" >&2
+  exit 1
+fi
+
+deb_url="https://packages.quest.app/linux/$deb_path"
+deb_hash="$(nix hash convert --hash-algo sha256 --from base16 "$deb_sha256_hex")"
+
+mac_sums="$(curl -fsSL "https://github.com/steenfatt/quest-releases/releases/download/v${latest_version}/SHA256SUMS.txt")"
+mac_sha256_hex="$(awk -v asset="Quest-${latest_version}-arm64-mac.zip" '$2 == asset { print $1; exit }' <<<"$mac_sums")"
+
+if [[ -z "$mac_sha256_hex" ]]; then
+  echo "Failed to locate Quest-${latest_version}-arm64-mac.zip in SHA256SUMS.txt" >&2
+  exit 1
+fi
+
+mac_hash="$(nix hash convert --hash-algo sha256 --from base16 "$mac_sha256_hex")"
+
+sed -i \
+  -e "s|version = \"[^\"]*\";|version = \"$latest_version\";|" \
+  -e "/x86_64-linux = fetchurl/,/};/s|url = \"https://packages.quest.app/linux/[^\"]*\";|url = \"$deb_url\";|" \
+  -e "/x86_64-linux = fetchurl/,/};/s|hash = \"sha256-[^\"]*\";|hash = \"$deb_hash\";|" \
+  -e "/aarch64-darwin = fetchurl/,/};/s|hash = \"sha256-[^\"]*\";|hash = \"$mac_hash\";|" \
+  "$pkg_file"
+
+echo "Updated quest: $current_version -> $latest_version"
