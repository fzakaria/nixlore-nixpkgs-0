From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 20:40:24 +0000
Message-ID: <499915.patch.73a282c481f4@nixpkgs.nixlore.dev>
In-Reply-To: <499915@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915/commits/73a282c481f45cbab0df646ee027331e3fc575ac
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package Valve's signed macOS bootstrap app behind the existing steam wrapper, keep the wrapped/unwrapped split aligned with nixpkgs conventions, and add a manifest-driven updater for the Darwin payload.
---
 pkgs/by-name/st/steam-unwrapped/darwin.nix    |  93 ++++++
 pkgs/by-name/st/steam-unwrapped/linux.nix     |  58 ++++
 pkgs/by-name/st/steam-unwrapped/package.nix   |  57 +---
 .../st/steam-unwrapped/update-darwin.py       | 278 ++++++++++++++++++
 pkgs/by-name/st/steam/darwin.nix              |  28 ++
 pkgs/by-name/st/steam/linux.nix               | 208 +++++++++++++
 pkgs/by-name/st/steam/package.nix             | 209 +------------
 7 files changed, 672 insertions(+), 259 deletions(-)
 create mode 100644 pkgs/by-name/st/steam-unwrapped/darwin.nix
 create mode 100644 pkgs/by-name/st/steam-unwrapped/linux.nix
 create mode 100755 pkgs/by-name/st/steam-unwrapped/update-darwin.py
 create mode 100644 pkgs/by-name/st/steam/darwin.nix
 create mode 100644 pkgs/by-name/st/steam/linux.nix

diff --git a/pkgs/by-name/st/steam-unwrapped/darwin.nix b/pkgs/by-name/st/steam-unwrapped/darwin.nix
new file mode 100644
index 000000000000..5e9e12d75891
--- /dev/null
+++ b/pkgs/by-name/st/steam-unwrapped/darwin.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  unzip,
+  file,
+  xcbuild,
+  ...
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "steam-unwrapped";
+
+  bootstrapVersion = "6.1";
+  clientVersion = "1773426488";
+  version = "${finalAttrs.bootstrapVersion}-${finalAttrs.clientVersion}";
+
+  srcFile = "appdmg_osx.zip.984652b88a9737e3f4e77c656d9ffa67d5042c2c";
+  src = fetchurl {
+    url = "https://client-update.fastly.steamstatic.com/${finalAttrs.srcFile}";
+    hash = "sha256-i/TOi0vLxQ9kKYjJVVWfYF56h3NyEW56Kz/RNVAEvts=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontUnpack = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+
+  nativeInstallCheckInputs = [
+    file
+    xcbuild
+  ];
+  doInstallCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    unzip -qq "$src"
+    tar -xzf SteamMacBootstrapper.tar.gz
+
+    find . -name '._*' -delete
+
+    mkdir -p "$out/Applications"
+    cp -R Steam.app "$out/Applications/"
+
+    mkdir -p "$out/bin"
+    makeWrapper "$out/Applications/Steam.app/Contents/MacOS/steam_osx" "$out/bin/steam"
+
+    runHook postInstall
+  '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    test -d "$out/Applications/Steam.app"
+    test -x "$out/bin/steam"
+    test -f "$out/Applications/Steam.app/Contents/MacOS/steam_osx"
+
+    ${file}/bin/file "$out/Applications/Steam.app/Contents/MacOS/steam_osx" | grep -F "arm64"
+
+    test "$(${xcbuild}/bin/PlistBuddy -c 'Print :CFBundleVersion' "$out/Applications/Steam.app/Contents/Info.plist" | tr -d '"')" = "${finalAttrs.bootstrapVersion}"
+    test -z "$(find "$out/Applications/Steam.app" -name '._*' -print -quit)"
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = ./update-darwin.py;
+
+  meta = {
+    description = "Digital distribution platform";
+    longDescription = ''
+      Steam is a video game digital distribution service and storefront from Valve.
+
+      On macOS this package installs Valve's signed Steam bootstrap app, which
+      updates itself at runtime outside of the Nix store.
+    '';
+    homepage = "https://store.steampowered.com/";
+    license = lib.licenses.unfreeRedistributable;
+    teams = with lib.teams; [ steam ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "steam";
+  };
+})
diff --git a/pkgs/by-name/st/steam-unwrapped/linux.nix b/pkgs/by-name/st/steam-unwrapped/linux.nix
new file mode 100644
index 000000000000..d654ba61f9b5
--- /dev/null
+++ b/pkgs/by-name/st/steam-unwrapped/linux.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "steam-unwrapped";
+  version = "1.0.0.85";
+
+  src = fetchurl {
+    # use archive url so the tarball doesn't 404 on a new release
+    url = "https://repo.steampowered.com/steam/archive/stable/steam_${finalAttrs.version}.tar.gz";
+    hash = "sha256-fy03Si+0E87VuBJRUUViGdkYolWHK0u3cBbLzPOLt/E=";
+  };
+
+  patches = [
+    # We copy the bootstrap file from the store, where it's read-only,
+    # so future attempts to update it with bare "cp" will fail.
+    # So, use "cp -f" to force an overwrite.
+    ./force-overwrite-bootstrap.patch
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  postInstall = ''
+    rm $out/bin/steamdeps
+
+    # install udev rules
+    mkdir -p $out/etc/udev/rules.d/
+    cp ./subprojects/steam-devices/*.rules $out/etc/udev/rules.d/
+    substituteInPlace $out/etc/udev/rules.d/60-steam-input.rules \
+      --replace-fail "/bin/sh" "${bash}/bin/bash"
+
+    # this just installs a link, "steam.desktop -> /lib/steam/steam.desktop"
+    rm $out/share/applications/steam.desktop
+    substitute steam.desktop $out/share/applications/steam.desktop \
+      --replace-fail /usr/bin/steam steam
+  '';
+
+  passthru.updateScript = ./update.py;
+
+  meta = {
+    description = "Digital distribution platform";
+    longDescription = ''
+      Steam is a video game digital distribution service and storefront from Valve.
+
+      To install on NixOS, please use the option `programs.steam.enable = true`.
+    '';
+    homepage = "https://store.steampowered.com/";
+    license = lib.licenses.unfreeRedistributable;
+    teams = with lib.teams; [ steam ];
+    mainProgram = "steam";
+  };
+})
diff --git a/pkgs/by-name/st/steam-unwrapped/package.nix b/pkgs/by-name/st/steam-unwrapped/package.nix
index d654ba61f9b5..65ee361da35c 100644
--- a/pkgs/by-name/st/steam-unwrapped/package.nix
+++ b/pkgs/by-name/st/steam-unwrapped/package.nix
@@ -1,58 +1,7 @@
 {
-  lib,
+  callPackage,
   stdenv,
-  fetchurl,
-  bash,
+  ...
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "steam-unwrapped";
-  version = "1.0.0.85";
-
-  src = fetchurl {
-    # use archive url so the tarball doesn't 404 on a new release
-    url = "https://repo.steampowered.com/steam/archive/stable/steam_${finalAttrs.version}.tar.gz";
-    hash = "sha256-fy03Si+0E87VuBJRUUViGdkYolWHK0u3cBbLzPOLt/E=";
-  };
-
-  patches = [
-    # We copy the bootstrap file from the store, where it's read-only,
-    # so future attempts to update it with bare "cp" will fail.
-    # So, use "cp -f" to force an overwrite.
-    ./force-overwrite-bootstrap.patch
-  ];
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  postInstall = ''
-    rm $out/bin/steamdeps
-
-    # install udev rules
-    mkdir -p $out/etc/udev/rules.d/
-    cp ./subprojects/steam-devices/*.rules $out/etc/udev/rules.d/
-    substituteInPlace $out/etc/udev/rules.d/60-steam-input.rules \
-      --replace-fail "/bin/sh" "${bash}/bin/bash"
-
-    # this just installs a link, "steam.desktop -> /lib/steam/steam.desktop"
-    rm $out/share/applications/steam.desktop
-    substitute steam.desktop $out/share/applications/steam.desktop \
-      --replace-fail /usr/bin/steam steam
-  '';
-
-  passthru.updateScript = ./update.py;
-
-  meta = {
-    description = "Digital distribution platform";
-    longDescription = ''
-      Steam is a video game digital distribution service and storefront from Valve.
-
-      To install on NixOS, please use the option `programs.steam.enable = true`.
-    '';
-    homepage = "https://store.steampowered.com/";
-    license = lib.licenses.unfreeRedistributable;
-    teams = with lib.teams; [ steam ];
-    mainProgram = "steam";
-  };
-})
+callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) { }
diff --git a/pkgs/by-name/st/steam-unwrapped/update-darwin.py b/pkgs/by-name/st/steam-unwrapped/update-darwin.py
new file mode 100755
index 000000000000..e5b46eaea20e
--- /dev/null
+++ b/pkgs/by-name/st/steam-unwrapped/update-darwin.py
@@ -0,0 +1,278 @@
+#!/usr/bin/env python3
+
+"""Update the Darwin Steam bootstrap package from Valve's public manifest."""
+
+from __future__ import annotations
+
+import io
+import pathlib
+import re
+import shutil
+import subprocess  # noqa: S404
+import sys
+import urllib.error
+import urllib.parse
+import urllib.request
+import zipfile
+from typing import NoReturn, cast
+
+MANIFEST_URL = "https://client-update.fastly.steamstatic.com/steam_client_osx"
+ARCHIVE_URL_PREFIX = "https://client-update.fastly.steamstatic.com/"
+PACKAGE_FILE = pathlib.Path(__file__).with_name("darwin.nix")
+VERSION_FILE = "SteamMacBootstrapper.version"
+OPEN_BRACE = chr(123)
+CLOSE_BRACE = chr(125)
+QUOTE = '"'
+HEX_SHA256_RE = re.compile(r"^[0-9a-f]{64}$")
+
+
+class ManifestError(ValueError):
+    """Raised when Valve's manifest is syntactically valid but structurally unexpected."""
+
+
+class UpdateError(RuntimeError):
+    """Raised when the updater cannot safely fetch or transform upstream metadata."""
+
+
+def _raise_manifest_error(message: str) -> NoReturn:
+    raise ManifestError(message)
+
+
+def _raise_update_error(message: str) -> NoReturn:
+    raise UpdateError(message)
+
+
+def _raise_type_error(message: str) -> NoReturn:
+    raise TypeError(message)
+
+
+def _write_stdout(message: str) -> None:
+    sys.stdout.write(f"{message}\n")
+
+
+def _write_stderr(message: str) -> None:
+    sys.stderr.write(f"{message}\n")
+
+
+def _tokenize(text: str) -> list[str]:
+    tokens: list[str] = []
+    idx = 0
+    while idx < len(text):
+        char = text[idx]
+        if char.isspace():
+            idx += 1
+            continue
+        if char in {OPEN_BRACE, CLOSE_BRACE}:
+            tokens.append(char)
+            idx += 1
+            continue
+        if char != QUOTE:
+            message = f"Unexpected character {char!r} while parsing manifest"
+            _raise_manifest_error(message)
+        idx += 1
+        start = idx
+        while idx < len(text) and text[idx] != QUOTE:
+            idx += 1
+        if idx >= len(text):
+            message = "Unterminated quoted string while parsing manifest"
+            _raise_manifest_error(message)
+        tokens.append(text[start:idx])
+        idx += 1
+    return tokens
+
+
+def _parse_mapping(
+    tokens: list[str], start: int = 0, *, top_level: bool = False
+) -> tuple[dict[str, object], int]:
+    data: dict[str, object] = {}
+    idx = start
+
+    while idx < len(tokens):
+        token = tokens[idx]
+        if token == CLOSE_BRACE:
+            if top_level:
+                message = "Unexpected closing brace at top level"
+                _raise_manifest_error(message)
+            return data, idx + 1
+        if token == OPEN_BRACE:
+            message = f"Unexpected opening brace at token {idx}"
+            _raise_manifest_error(message)
+
+        key = token
+        idx += 1
+        if idx >= len(tokens):
+            message = f"Missing value for key {key!r}"
+            _raise_manifest_error(message)
+
+        value_token = tokens[idx]
+        idx += 1
+        if value_token == OPEN_BRACE:
+            value, idx = _parse_mapping(tokens, idx, top_level=False)
+        elif value_token == CLOSE_BRACE:
+            message = f"Unexpected closing brace after key {key!r}"
+            _raise_manifest_error(message)
+        else:
+            value = value_token
+
+        data[key] = value
+
+    if top_level:
+        return data, idx
+
+    message = "Unexpected end of manifest while parsing nested mapping"
+    _raise_manifest_error(message)
+
+
+def _parse_manifest(text: str) -> dict[str, object]:
+    tokens = _tokenize(text)
+    parsed, next_index = _parse_mapping(tokens, top_level=True)
+    if next_index != len(tokens):
+        message = "Trailing tokens after manifest parse"
+        _raise_manifest_error(message)
+    return parsed
+
+
+def _validate_https_url(url: str) -> str:
+    parsed = urllib.parse.urlparse(url)
+    if parsed.scheme != "https" or not parsed.netloc:
+        message = f"Refusing non-HTTPS or malformed URL: {url}"
+        _raise_update_error(message)
+    return url
+
+
+def _fetch_bytes(url: str) -> bytes:
+    validated_url = _validate_https_url(url)
+    with urllib.request.urlopen(validated_url) as response:  # noqa: S310
+        return response.read()
+
+
+def _fetch_text(url: str) -> str:
+    return _fetch_bytes(url).decode("utf-8")
+
+
+def _bootstrap_version_from_archive(archive_bytes: bytes) -> str:
+    with zipfile.ZipFile(io.BytesIO(archive_bytes)) as archive:
+        return archive.read(VERSION_FILE).decode("utf-8").strip()
+
+
+def _find_nix() -> str:
+    nix_path = shutil.which("nix")
+    if nix_path is None:
+        message = "Could not find `nix` in PATH"
+        _raise_update_error(message)
+    return nix_path
+
+
+def _to_sri(hex_hash: str) -> str:
+    if HEX_SHA256_RE.fullmatch(hex_hash) is None:
+        message = f"Expected a lowercase hexadecimal SHA-256 digest, got {hex_hash!r}"
+        _raise_update_error(message)
+
+    completed = subprocess.run(  # noqa: S603
+        [
+            _find_nix(),
+            "hash",
+            "convert",
+            "--hash-algo",
+            "sha256",
+            "--from",
+            "base16",
+            "--to",
+            "sri",
+            hex_hash,
+        ],
+        check=True,
+        capture_output=True,
+        text=True,
+    )
+    return completed.stdout.strip()
+
+
+def _replace_once(content: str, pattern: str, replacement: str) -> str:
+    updated, count = re.subn(pattern, replacement, content, count=1)
+    if count != 1:
+        message = f"Expected to replace exactly one occurrence of {pattern!r}"
+        _raise_update_error(message)
+    return updated
+
+
+def _require_mapping(value: object, *, name: str) -> dict[str, object]:
+    if not isinstance(value, dict):
+        message = f"Manifest {name!r} entry is not a mapping"
+        _raise_type_error(message)
+
+    if not all(isinstance(key, str) for key in value):
+        message = f"Manifest {name!r} entry contains a non-string key"
+        _raise_type_error(message)
+
+    return cast("dict[str, object]", value)
+
+
+def _require_string(value: object, *, name: str) -> str:
+    if not isinstance(value, str):
+        message = f"Manifest {name!r} entry is not a string"
+        _raise_type_error(message)
+    return value
+
+
+def _main() -> int:
+    manifest = _parse_manifest(_fetch_text(MANIFEST_URL))
+    osx = _require_mapping(manifest.get("osx"), name="osx")
+    appdmg = _require_mapping(osx.get("appdmg_osx"), name="appdmg_osx")
+
+    client_version = _require_string(osx.get("version"), name="osx.version")
+    src_file = _require_string(appdmg.get("file"), name="appdmg_osx.file")
+    src_hash_hex = _require_string(appdmg.get("sha2"), name="appdmg_osx.sha2")
+
+    archive_url = f"{ARCHIVE_URL_PREFIX}{src_file}"
+    archive_bytes = _fetch_bytes(archive_url)
+    bootstrap_version = _bootstrap_version_from_archive(archive_bytes)
+    src_hash = _to_sri(src_hash_hex)
+
+    original = PACKAGE_FILE.read_text(encoding="utf-8")
+    updated = _replace_once(
+        original,
+        r'bootstrapVersion = ".*?";',
+        f'bootstrapVersion = "{bootstrap_version}";',
+    )
+    updated = _replace_once(
+        updated,
+        r'clientVersion = ".*?";',
+        f'clientVersion = "{client_version}";',
+    )
+    updated = _replace_once(
+        updated,
+        r'srcFile = ".*?";',
+        f'srcFile = "{src_file}";',
+    )
+    updated = _replace_once(updated, r'hash = ".*?";', f'hash = "{src_hash}";')
+
+    if updated != original:
+        PACKAGE_FILE.write_text(updated, encoding="utf-8")
+        _write_stdout(
+            "Updated steam-unwrapped Darwin package to bootstrap "
+            f"{bootstrap_version}, client {client_version}"
+        )
+    else:
+        _write_stdout(
+            "steam-unwrapped Darwin package already at bootstrap "
+            f"{bootstrap_version}, client {client_version}"
+        )
+
+    return 0
+
+
+if __name__ == "__main__":
+    try:
+        sys.exit(_main())
+    except (
+        ManifestError,
+        OSError,
+        subprocess.CalledProcessError,
+        TypeError,
+        UpdateError,
+        urllib.error.URLError,
+        zipfile.BadZipFile,
+    ) as exc:
+        _write_stderr(f"error: {exc}")
+        sys.exit(1)
diff --git a/pkgs/by-name/st/steam/darwin.nix b/pkgs/by-name/st/steam/darwin.nix
new file mode 100644
index 000000000000..e46c05bfe427
--- /dev/null
+++ b/pkgs/by-name/st/steam/darwin.nix
@@ -0,0 +1,28 @@
+{
+  steam-unwrapped,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "steam";
+  inherit (steam-unwrapped) version meta;
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    ln -s ${steam-unwrapped}/Applications "$out/Applications"
+    ln -s ${steam-unwrapped}/bin "$out/bin"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    run = throw "steam-run is only available for Linux; the Darwin steam package installs Valve's bootstrap app bundle.";
+    run-free = throw "steam-run-free is only available for Linux; the Darwin steam package installs Valve's bootstrap app bundle.";
+  };
+}
diff --git a/pkgs/by-name/st/steam/linux.nix b/pkgs/by-name/st/steam/linux.nix
new file mode 100644
index 000000000000..910e4b5aadde
--- /dev/null
+++ b/pkgs/by-name/st/steam/linux.nix
@@ -0,0 +1,208 @@
+{
+  lib,
+  steam-unwrapped,
+  buildFHSEnv,
+  writeShellScript,
+  extraPkgs ? pkgs: [ ], # extra packages to add to targetPkgs
+  extraLibraries ? pkgs: [ ], # extra packages to add to multiPkgs
+  extraProfile ? "", # string to append to profile
+  extraPreBwrapCmds ? "", # extra commands to run before calling bubblewrap
+  extraBwrapArgs ? [ ], # extra arguments to pass to bubblewrap (real default is at usage site)
+  extraArgs ? "", # arguments to always pass to steam
+  extraEnv ? { }, # Environment variables to pass to Steam
+  privateTmp ? true, # if the steam bubblewrap should isolate /tmp
+}:
+let
+  buildRuntimeEnv =
+    {
+      extraPkgs ? pkgs: [ ],
+      extraLibraries ? pkgs: [ ],
+      extraProfile ? "",
+      extraPreBwrapCmds ? "",
+      extraBwrapArgs ? [ ],
+      extraEnv ? { },
+      privateTmp ? true,
+      ...
+    }@args:
+    buildFHSEnv (
+      (removeAttrs args [
+        "extraPkgs"
+        "extraLibraries"
+        "extraProfile"
+        "extraPreBwrapCmds"
+        "extraBwrapArgs"
+        "extraArgs"
+        "extraEnv"
+      ])
+      // {
+        inherit privateTmp;
+
+        multiArch = true;
+        includeClosures = true;
+
+        # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#command-line-tools
+        targetPkgs =
+          pkgs:
+          with pkgs;
+          [
+            bash
+            coreutils
+            file
+            lsb-release # not documented, called from Big Picture
+            pciutils # not documented, complains about lspci on startup
+            glibc_multi.bin
+            usbutils # not documented, complains about lsusb on startup (needed for the 'Enter VR Mode' button to appear)
+            xdg-utils # calls xdg-open occasionally
+            xz
+            zenity
+
+            # Steam expects it to be /sbin specifically
+            (pkgs.runCommand "sbin-ldconfig" { } ''
+              mkdir -p $out/sbin
+              ln -s /bin/ldconfig $out/sbin/ldconfig
+            '')
+
+            # crashes on startup if it can't find libx11 locale files
+            (pkgs.runCommand "xorg-locale" { } ''
+              mkdir -p $out
+              ln -s ${libx11}/share $out/share
+            '')
+          ]
+          ++ extraPkgs pkgs;
+
+        # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#shared-libraries
+        multiPkgs =
+          pkgs:
+          with pkgs;
+          [
+            glibc
+            libxcrypt
+            libGL
+
+            libdrm
+            libgbm
+            udev
+            libudev0-shim
+            libva
+            vulkan-loader
+
+            networkmanager
+            # not documented, used for network status things in Big Picture
+            # FIXME: figure out how to only build libnm?
+            libcap # not documented, required by srt-bwrap
+          ]
+          ++ extraLibraries pkgs;
+
+        profile = ''
+          # prevents log spam from SteamRT GTK trying to load host GIO modules
+          unset GIO_EXTRA_MODULES
+
+          # udev event notifications don't work reliably inside containers.
+          # SDL2 already tries to automatically detect flatpak and pressure-vessel
+          # and falls back to inotify-based discovery [1]. We make SDL2 do the
+          # same by telling it explicitly.
+          #
+          # [1] <https://github.com/libsdl-org/SDL/commit/8e2746cfb6e1f1a1da5088241a1440fd2535e321>
+          export SDL_JOYSTICK_DISABLE_UDEV=1
+
+          # This is needed for IME (e.g. iBus, fcitx5) to function correctly on non-CJK locales
+          # https://github.com/ValveSoftware/steam-for-linux/issues/781#issuecomment-2004757379
+          export GTK_IM_MODULE='xim'
+
+          # See https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#graphics-driver
+          export LIBGL_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
+          export __EGL_VENDOR_LIBRARY_DIRS=/run/opengl-driver/share/glvnd/egl_vendor.d:/run/opengl-driver-32/share/glvnd/egl_vendor.d
+          export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
+          export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
+
+          # Steam gets confused by the symlinks to bind mounts to symlinks /etc/localtime ends up being, so help it out.
+          # See also: https://github.com/flathub/com.valvesoftware.Steam/blob/28481f09f33c12b6ac7421d13af9ed1523c54ec4/steam_wrapper/steam_wrapper.py#L160
+          if [ -z ''${TZ+x} ]; then
+            new_TZ="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')"
+            if [ $? -eq 0 ]; then
+              export TZ="$new_TZ"
+            fi
+          fi
+
+          set -a
+          ${lib.toShellVars extraEnv}
+          set +a
+
+          ${extraProfile}
+        '';
+
+        inherit extraPreBwrapCmds;
+
+        extraBwrapArgs = [
+          # Steam will dump crash reports here, make those more accessible
+          "--bind-try /tmp/dumps /tmp/dumps"
+        ]
+        ++ extraBwrapArgs;
+      }
+    );
+in
+buildRuntimeEnv {
+  pname = "steam";
+  inherit (steam-unwrapped) version meta;
+
+  extraPkgs = pkgs: [ steam-unwrapped ] ++ extraPkgs pkgs;
+  inherit
+    extraLibraries
+    extraProfile
+    extraPreBwrapCmds
+    extraBwrapArgs
+    extraEnv
+    privateTmp
+    ;
+
+  runScript = writeShellScript "steam-wrapped" ''
+    exec steam ${extraArgs} "$@"
+  '';
+
+  extraInstallCommands = ''
+    ln -s ${steam-unwrapped}/share $out/share
+  '';
+
+  passthru =
+    let
+      makeSteamRun =
+        package:
+        buildRuntimeEnv {
+          inherit (steam-unwrapped) version;
+          pname = "steam-run";
+
+          extraPkgs = pkgs: package ++ extraPkgs pkgs;
+
+          inherit
+            extraLibraries
+            extraProfile
+            extraPreBwrapCmds
+            extraBwrapArgs
+            extraEnv
+            privateTmp
+            ;
+
+          runScript = writeShellScript "steam-run" ''
+            if [ $# -eq 0 ]; then
+              echo "Usage: steam-run command-to-run args..." >&2
+              exit 1
+            fi
+
+            exec "$@"
+          '';
+
+          meta = {
+            description = "Run commands in the same FHS environment that is used for Steam";
+            mainProgram = "steam-run";
+            name = "steam-run";
+            license = lib.licenses.mit;
+          };
+        };
+    in
+    {
+      inherit buildRuntimeEnv;
+
+      run = makeSteamRun [ steam-unwrapped ];
+      run-free = makeSteamRun [ ];
+    };
+}
diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 910e4b5aadde..65ee361da35c 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -1,208 +1,7 @@
 {
-  lib,
-  steam-unwrapped,
-  buildFHSEnv,
-  writeShellScript,
-  extraPkgs ? pkgs: [ ], # extra packages to add to targetPkgs
-  extraLibraries ? pkgs: [ ], # extra packages to add to multiPkgs
-  extraProfile ? "", # string to append to profile
-  extraPreBwrapCmds ? "", # extra commands to run before calling bubblewrap
-  extraBwrapArgs ? [ ], # extra arguments to pass to bubblewrap (real default is at usage site)
-  extraArgs ? "", # arguments to always pass to steam
-  extraEnv ? { }, # Environment variables to pass to Steam
-  privateTmp ? true, # if the steam bubblewrap should isolate /tmp
+  callPackage,
+  stdenv,
+  ...
 }:
-let
-  buildRuntimeEnv =
-    {
-      extraPkgs ? pkgs: [ ],
-      extraLibraries ? pkgs: [ ],
-      extraProfile ? "",
-      extraPreBwrapCmds ? "",
-      extraBwrapArgs ? [ ],
-      extraEnv ? { },
-      privateTmp ? true,
-      ...
-    }@args:
-    buildFHSEnv (
-      (removeAttrs args [
-        "extraPkgs"
-        "extraLibraries"
-        "extraProfile"
-        "extraPreBwrapCmds"
-        "extraBwrapArgs"
-        "extraArgs"
-        "extraEnv"
-      ])
-      // {
-        inherit privateTmp;
 
-        multiArch = true;
-        includeClosures = true;
-
-        # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#command-line-tools
-        targetPkgs =
-          pkgs:
-          with pkgs;
-          [
-            bash
-            coreutils
-            file
-            lsb-release # not documented, called from Big Picture
-            pciutils # not documented, complains about lspci on startup
-            glibc_multi.bin
-            usbutils # not documented, complains about lsusb on startup (needed for the 'Enter VR Mode' button to appear)
-            xdg-utils # calls xdg-open occasionally
-            xz
-            zenity
-
-            # Steam expects it to be /sbin specifically
-            (pkgs.runCommand "sbin-ldconfig" { } ''
-              mkdir -p $out/sbin
-              ln -s /bin/ldconfig $out/sbin/ldconfig
-            '')
-
-            # crashes on startup if it can't find libx11 locale files
-            (pkgs.runCommand "xorg-locale" { } ''
-              mkdir -p $out
-              ln -s ${libx11}/share $out/share
-            '')
-          ]
-          ++ extraPkgs pkgs;
-
-        # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#shared-libraries
-        multiPkgs =
-          pkgs:
-          with pkgs;
-          [
-            glibc
-            libxcrypt
-            libGL
-
-            libdrm
-            libgbm
-            udev
-            libudev0-shim
-            libva
-            vulkan-loader
-
-            networkmanager
-            # not documented, used for network status things in Big Picture
-            # FIXME: figure out how to only build libnm?
-            libcap # not documented, required by srt-bwrap
-          ]
-          ++ extraLibraries pkgs;
-
-        profile = ''
-          # prevents log spam from SteamRT GTK trying to load host GIO modules
-          unset GIO_EXTRA_MODULES
-
-          # udev event notifications don't work reliably inside containers.
-          # SDL2 already tries to automatically detect flatpak and pressure-vessel
-          # and falls back to inotify-based discovery [1]. We make SDL2 do the
-          # same by telling it explicitly.
-          #
-          # [1] <https://github.com/libsdl-org/SDL/commit/8e2746cfb6e1f1a1da5088241a1440fd2535e321>
-          export SDL_JOYSTICK_DISABLE_UDEV=1
-
-          # This is needed for IME (e.g. iBus, fcitx5) to function correctly on non-CJK locales
-          # https://github.com/ValveSoftware/steam-for-linux/issues/781#issuecomment-2004757379
-          export GTK_IM_MODULE='xim'
-
-          # See https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#graphics-driver
-          export LIBGL_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
-          export __EGL_VENDOR_LIBRARY_DIRS=/run/opengl-driver/share/glvnd/egl_vendor.d:/run/opengl-driver-32/share/glvnd/egl_vendor.d
-          export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
-          export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
-
-          # Steam gets confused by the symlinks to bind mounts to symlinks /etc/localtime ends up being, so help it out.
-          # See also: https://github.com/flathub/com.valvesoftware.Steam/blob/28481f09f33c12b6ac7421d13af9ed1523c54ec4/steam_wrapper/steam_wrapper.py#L160
-          if [ -z ''${TZ+x} ]; then
-            new_TZ="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')"
-            if [ $? -eq 0 ]; then
-              export TZ="$new_TZ"
-            fi
-          fi
-
-          set -a
-          ${lib.toShellVars extraEnv}
-          set +a
-
-          ${extraProfile}
-        '';
-
-        inherit extraPreBwrapCmds;
-
-        extraBwrapArgs = [
-          # Steam will dump crash reports here, make those more accessible
-          "--bind-try /tmp/dumps /tmp/dumps"
-        ]
-        ++ extraBwrapArgs;
-      }
-    );
-in
-buildRuntimeEnv {
-  pname = "steam";
-  inherit (steam-unwrapped) version meta;
-
-  extraPkgs = pkgs: [ steam-unwrapped ] ++ extraPkgs pkgs;
-  inherit
-    extraLibraries
-    extraProfile
-    extraPreBwrapCmds
-    extraBwrapArgs
-    extraEnv
-    privateTmp
-    ;
-
-  runScript = writeShellScript "steam-wrapped" ''
-    exec steam ${extraArgs} "$@"
-  '';
-
-  extraInstallCommands = ''
-    ln -s ${steam-unwrapped}/share $out/share
-  '';
-
-  passthru =
-    let
-      makeSteamRun =
-        package:
-        buildRuntimeEnv {
-          inherit (steam-unwrapped) version;
-          pname = "steam-run";
-
-          extraPkgs = pkgs: package ++ extraPkgs pkgs;
-
-          inherit
-            extraLibraries
-            extraProfile
-            extraPreBwrapCmds
-            extraBwrapArgs
-            extraEnv
-            privateTmp
-            ;
-
-          runScript = writeShellScript "steam-run" ''
-            if [ $# -eq 0 ]; then
-              echo "Usage: steam-run command-to-run args..." >&2
-              exit 1
-            fi
-
-            exec "$@"
-          '';
-
-          meta = {
-            description = "Run commands in the same FHS environment that is used for Steam";
-            mainProgram = "steam-run";
-            name = "steam-run";
-            license = lib.licenses.mit;
-          };
-        };
-    in
-    {
-      inherit buildRuntimeEnv;
-
-      run = makeSteamRun [ steam-unwrapped ];
-      run-free = makeSteamRun [ ];
-    };
-}
+callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) { }
