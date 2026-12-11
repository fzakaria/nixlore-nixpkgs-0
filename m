From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-phoenix: init at 2.0.101321
Date: Fri, 11 Dec 2026 11:40:47 +0000
Message-ID: <600743.patch.5e392d683bf8@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743/commits/5e392d683bf8d81462b23a7891e93151b51e63b2
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord-phoenix/darwin.nix   |  57 ++++++
 pkgs/by-name/di/discord-phoenix/linux.nix    | 189 +++++++++++++++++++
 pkgs/by-name/di/discord-phoenix/package.nix  |  40 ++++
 pkgs/by-name/di/discord-phoenix/sources.json |  17 ++
 pkgs/by-name/di/discord-phoenix/update.sh    |  30 +++
 5 files changed, 333 insertions(+)
 create mode 100644 pkgs/by-name/di/discord-phoenix/darwin.nix
 create mode 100644 pkgs/by-name/di/discord-phoenix/linux.nix
 create mode 100644 pkgs/by-name/di/discord-phoenix/package.nix
 create mode 100644 pkgs/by-name/di/discord-phoenix/sources.json
 create mode 100755 pkgs/by-name/di/discord-phoenix/update.sh

diff --git a/pkgs/by-name/di/discord-phoenix/darwin.nix b/pkgs/by-name/di/discord-phoenix/darwin.nix
new file mode 100644
index 000000000000..006ee4ebb8b2
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix/darwin.nix
@@ -0,0 +1,57 @@
+{
+  stdenvNoCC,
+  brotli,
+  makeBinaryWrapper,
+  python3,
+  pname,
+  version,
+  src,
+  passthru,
+  meta,
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    passthru
+    meta
+    ;
+  strictDeps = true;
+  nativeBuildInputs = [
+    brotli
+    makeBinaryWrapper
+    python3
+  ];
+  dontUnpack = true;
+  # Preserve the signatures on the application and its bundled frameworks
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    app="$out/Applications/Discord Phoenix.app"
+    mkdir -p "$app" "$out/bin"
+    brotli -dc "$src" | tar -xf - -C "$app" --strip-components=2 --wildcards 'files/*.app/*'
+
+    # Direct launches need the executable and environment used by Launch Services
+    executable=$(python3 - "$app/Contents/Info.plist" <<'PY'
+    import plistlib
+    import sys
+
+    with open(sys.argv[1], "rb") as f:
+        info = plistlib.load(f)
+    print(info["CFBundleExecutable"])
+    with open("wrapper-args", "wb") as f:
+        for key, value in info.get("LSEnvironment", {}).items():
+            f.write(b"--set-default\0" + key.encode() + b"\0" + value.encode() + b"\0")
+    PY
+    )
+    test -x "$app/Contents/MacOS/$executable"
+    mapfile -d "" -t args < wrapper-args
+    makeBinaryWrapper "$app/Contents/MacOS/$executable" "$out/bin/${pname}" "''${args[@]}"
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/di/discord-phoenix/linux.nix b/pkgs/by-name/di/discord-phoenix/linux.nix
new file mode 100644
index 000000000000..9d759df14a18
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix/linux.nix
@@ -0,0 +1,189 @@
+{
+  lib,
+  stdenv,
+  pkgs,
+  buildFHSEnv,
+  brotli,
+  autoPatchelfHook,
+  addDriverRunpath,
+  wrapGAppsHook3,
+  makeDesktopItem,
+  makeShellWrapper,
+  mesa,
+  runCommand,
+  pname,
+  version,
+  src,
+  passthru,
+  meta,
+  useFHSEnv,
+}:
+
+let
+  inherit (stdenv.hostPlatform) isAarch64;
+  launcher = if isAarch64 then "DiscordDevelopment" else "Discord";
+  host = if isAarch64 then "DiscordDevelopment" else "discord-phoenix";
+  installPayload = ''
+    mkdir -p "$app"
+    brotli -dc "$src" | tar -xf - --strip-components=1 -C "$app" files
+    test -x "$app/bin/${host}"
+  '';
+  payload =
+    runCommand "${pname}-payload-${version}"
+      {
+        inherit pname version src;
+        meta = { inherit (meta) license platforms sourceProvenance; };
+        nativeBuildInputs = [ brotli ];
+      }
+      ''
+        app="$out"
+        ${installPayload}
+        test -x "$app/${launcher}"
+      '';
+  appId = "com.discord.libdiscord";
+  desktopItem = makeDesktopItem {
+    name = appId;
+    desktopName = "Discord Phoenix";
+    genericName = "Instant Messenger";
+    exec = "${pname} %u";
+    icon = if isAarch64 then appId else "internet-chat";
+    mimeTypes = [ "x-scheme-handler/discord" ];
+    startupWMClass = appId;
+    categories = [
+      "Network"
+      "InstantMessaging"
+    ];
+  };
+  installDesktop = ''
+    mkdir -p "$out/share"
+    ln -s ${desktopItem}/share/applications "$out/share/applications"
+    ln -s "$app/share/doc" "$out/share/doc"
+    ${lib.optionalString isAarch64 ''
+      ln -s "$app/share/icons" "$out/share/icons"
+    ''}
+  '';
+  runtimeFor =
+    p: with p; {
+      linked = [
+        alsa-lib
+        at-spi2-core
+        cairo
+        cups.lib
+        dbus.lib
+        expat
+        glib
+        libgbm
+        libpulseaudio
+        libx11
+        libxcb
+        libxcomposite
+        libxdamage
+        libxext
+        libxfixes
+        libxkbcommon
+        libxrandr
+        nspr
+        nss
+        pango
+        systemdLibs
+      ];
+      # Loaded at runtime by the host, media process and CEF helpers
+      dlopen = [
+        curl.out
+        fontconfig
+        gdk-pixbuf
+        gst_all_1.gstreamer
+        gtk3
+        krb5.lib
+        libglvnd
+        libva
+        libxcursor
+        pciutils
+        pipewire
+        speechd-minimal
+        vulkan-loader
+        wayland
+      ];
+      gstPlugins = with gst_all_1; [
+        gst-libav
+        gst-plugins-bad
+        gst-plugins-base
+        gst-plugins-good
+      ];
+      tools = [
+        pciutils
+        xdg-utils
+        zenity
+      ];
+    };
+  common = {
+    inherit
+      pname
+      version
+      passthru
+      meta
+      ;
+  };
+in
+if useFHSEnv then
+  buildFHSEnv (
+    common
+    // {
+      runScript = "${payload}/${launcher}";
+      targetPkgs =
+        p:
+        let
+          runtime = runtimeFor p;
+        in
+        runtime.linked ++ runtime.dlopen ++ runtime.gstPlugins ++ runtime.tools ++ [ p.mesa ];
+      extraInstallCommands = ''
+        app=${payload}
+        ${installDesktop}
+      '';
+    }
+  )
+else
+  let
+    runtime = runtimeFor pkgs;
+  in
+  stdenv.mkDerivation (
+    common
+    // {
+      inherit src;
+      strictDeps = true;
+      dontUnpack = true;
+      dontStrip = true;
+      dontWrapGApps = true;
+      nativeBuildInputs = [
+        autoPatchelfHook
+        brotli
+        makeShellWrapper
+        wrapGAppsHook3
+      ];
+      buildInputs = runtime.linked ++ runtime.dlopen ++ runtime.gstPlugins ++ [ stdenv.cc.cc.lib ];
+      autoPatchelfFlags = [ "--preserve-origin" ];
+      appendRunpaths = map (pkg: "${lib.getLib pkg}/lib") runtime.dlopen ++ [
+        "${addDriverRunpath.driverLink}/lib"
+      ];
+      installPhase = ''
+        runHook preInstall
+        app="$out/opt/${pname}"
+        ${installPayload}
+        # The sandboxed helper loads OpenH264 from a memfd without a runpath
+        find "$app" -type f -name discord-openh264-helper \
+          -exec patchelf --add-needed libstdc++.so.6 {} \;
+        ${installDesktop}
+        runHook postInstall
+      '';
+      preFixup = ''
+        mkdir -p "$out/bin"
+        # Outside NixOS, host Vulkan drivers may depend on non-store libraries
+        makeShellWrapper "$out/opt/${pname}/bin/${host}" "$out/bin/${pname}" \
+          --run 'if [[ ! -d ${addDriverRunpath.driverLink}/share/vulkan/icd.d && -z $VK_ADD_DRIVER_FILES ]]; then
+            export VK_ADD_DRIVER_FILES=${mesa}/share/vulkan/icd.d
+          fi' \
+          "''${gappsWrapperArgs[@]}" \
+          --suffix PATH : ${lib.makeBinPath runtime.tools}
+      '';
+    }
+  )
diff --git a/pkgs/by-name/di/discord-phoenix/package.nix b/pkgs/by-name/di/discord-phoenix/package.nix
new file mode 100644
index 000000000000..1bec2dde1e14
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  callPackage,
+  fetchurl,
+  discord-phoenix,
+  useFHSEnv ? true,
+}:
+
+let
+  sources = lib.importJSON ./sources.json;
+  source = sources.${stdenvNoCC.hostPlatform.system};
+  platformArgs = {
+    pname = "discord-phoenix";
+    inherit (source) version;
+    src = fetchurl {
+      inherit (source) url hash;
+      name = "discord-phoenix-${source.version}-${stdenvNoCC.hostPlatform.system}.distro";
+    };
+    passthru = {
+      updateScript = ./update.sh;
+      tests = lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux {
+        noFHSEnv = discord-phoenix.override { useFHSEnv = false; };
+      };
+    };
+    meta = {
+      description = "Discord's experimental native desktop client";
+      homepage = "https://discord.com/";
+      license = lib.licenses.unfree;
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      maintainers = [ lib.maintainers._4evy ];
+      platforms = builtins.attrNames sources;
+      mainProgram = "discord-phoenix";
+    };
+  };
+in
+if stdenvNoCC.hostPlatform.isDarwin then
+  callPackage ./darwin.nix platformArgs
+else
+  callPackage ./linux.nix (platformArgs // { inherit useFHSEnv; })
diff --git a/pkgs/by-name/di/discord-phoenix/sources.json b/pkgs/by-name/di/discord-phoenix/sources.json
new file mode 100644
index 000000000000..9e402e964fdb
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix/sources.json
@@ -0,0 +1,17 @@
+{
+  "aarch64-darwin": {
+    "version": "2.0.101321",
+    "url": "https://stable.dl2.discordapp.net/distro/phoenix/stable/osx/arm64/2.0.101321/full.distro",
+    "hash": "sha256:ba983368bb65394683e5b7fcad5e15800ddbc1ef2a480c165199131518e33e93"
+  },
+  "aarch64-linux": {
+    "version": "2.0.2",
+    "url": "https://development.dl2.discordapp.net/distro/phoenix/development/linux/arm64/2.0.2/full.distro",
+    "hash": "sha256:86d0af33f9defaaae2e30450b5edc7518e26c1c74f3fedf28d051ff59846c403"
+  },
+  "x86_64-linux": {
+    "version": "2.0.101321",
+    "url": "https://stable.dl2.discordapp.net/distro/phoenix/stable/linux/x64/2.0.101321/full.distro",
+    "hash": "sha256:50cbc79631bd1f426f01b775333c0c2d579aa4e565c227d8bbb5fe38c6128577"
+  }
+}
diff --git a/pkgs/by-name/di/discord-phoenix/update.sh b/pkgs/by-name/di/discord-phoenix/update.sh
new file mode 100755
index 000000000000..850e35766275
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq
+set -euo pipefail
+
+sources=$(dirname -- "$0")/sources.json
+work=$(mktemp -d "${sources}.XXXXXX")
+trap 'rm -rf -- "$work"' EXIT
+
+fetch() {
+  local system=$1 platform=$2 arch=$3 channel=$4
+  curl --fail --silent --show-error --max-time 30 --get \
+    --data-urlencode "channel=$channel" --data-urlencode "platform=$platform" \
+    --data-urlencode "arch=$arch" https://updates.discord.com/distributions/phoenix/manifests/latest |
+    jq -e --arg system "$system" --arg target "$platform/$arch" --arg channel "$channel" '
+      if .required_modules == [] then .full
+      else error("\($system): standalone host cannot supply required_modules=\(.required_modules)")
+      end
+      | (.host_version | map(tostring) | join(".")) as $version
+      | select($version | test("^[0-9]+(\\.[0-9]+)+$"))
+      | select(.url == "https://\($channel).dl2.discordapp.net/distro/phoenix/\($channel)/\($target)/\($version)/full.distro")
+      | select(.package_sha256 | test("^[0-9a-f]{64}$"))
+      | {($system): {version: $version, url, hash: ("sha256:" + .package_sha256)}}'
+}
+
+fetch aarch64-darwin osx arm64 stable > "$work/aarch64-darwin.json"
+# Discord does not publish a stable Linux ARM64 artifact
+fetch aarch64-linux linux arm64 development > "$work/aarch64-linux.json"
+fetch x86_64-linux linux x64 stable > "$work/x86_64-linux.json"
+jq -s 'add' "$work"/*.json > "$work/sources.json"
+mv -- "$work/sources.json" "$sources"
