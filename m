From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opence{,-unwrapped}: init at 343
Date: Sun, 08 Nov 2026 06:09:16 +0000
Message-ID: <584840.patch.5dcfb2db575e@nixpkgs.nixlore.dev>
In-Reply-To: <584840@nixpkgs.nixlore.dev>
References: <584840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584840/commits/5dcfb2db575e7f11f7144db3db0cd7f1c734cd5a
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../op/opence-unwrapped/extract-xiso.patch    | 52 ++++++++++
 pkgs/by-name/op/opence-unwrapped/package.nix  |  4 +
 .../by-name/op/opence-unwrapped/unwrapped.nix | 94 +++++++++++++++++++
 pkgs/by-name/op/opence/launcher.sh            | 15 +++
 pkgs/by-name/op/opence/package.nix            | 73 ++++++++++++++
 5 files changed, 238 insertions(+)
 create mode 100644 pkgs/by-name/op/opence-unwrapped/extract-xiso.patch
 create mode 100644 pkgs/by-name/op/opence-unwrapped/package.nix
 create mode 100644 pkgs/by-name/op/opence-unwrapped/unwrapped.nix
 create mode 100644 pkgs/by-name/op/opence/launcher.sh
 create mode 100644 pkgs/by-name/op/opence/package.nix

diff --git a/pkgs/by-name/op/opence-unwrapped/extract-xiso.patch b/pkgs/by-name/op/opence-unwrapped/extract-xiso.patch
new file mode 100644
index 000000000000..a165f5a93b1b
--- /dev/null
+++ b/pkgs/by-name/op/opence-unwrapped/extract-xiso.patch
@@ -0,0 +1,52 @@
+--- a/port/linux/src/server_mode.c
++++ b/port/linux/src/server_mode.c
+@@ -16,6 +16,7 @@
+ #include "port_config.h"
+ #include "posix.h"
+ #include "server_mode.h"
++#include "xiso.h"
+ 
+ #if HALO_SERVER_BUILD
+ 
+@@ -166,6 +167,7 @@
+ 		"  --server         a dedicated server (docs/dedicated_server.md)\n"
+ 		"  --probe [<invite>]  prints the invite's game (or the LAN's first) as one line of JSON\n"
+ 		"  --config <file>  the settings file (else config.toml beside the executable)\n"
++		"  --extract-xiso <image> <destination>  extracts the Xbox maps without a display\n"
+ 		"  --keygen         writes a publisher key for the master servers and prints its public key\n"
+ 		"  --sign <text>    prints the publisher key's signature of the text (an application's proof)\n"
+ 		"  --version        prints the build and its network version\n");
+@@ -187,6 +189,23 @@
+ 		if (!strcmp(argument, "--help") || !strcmp(argument, "-h"))
+ 		{
+ 			print_help();
++			exit(EXIT_SUCCESS);
++		}
++		if (!strcmp(argument, "--extract-xiso"))
++		{
++			char image[4096], destination[4096], error[512];
++
++			if (!posix_command_line_argument(index + 1, image, sizeof(image)) ||
++				!posix_command_line_argument(index + 2, destination, sizeof(destination)))
++			{
++				fprintf(stderr, "Usage: opence --extract-xiso IMAGE DESTINATION\n");
++				exit(EXIT_FAILURE);
++			}
++			if (!xiso_extract_maps(image, destination, NULL, NULL, error, sizeof(error)))
++			{
++				fprintf(stderr, "%s\n", error);
++				exit(EXIT_FAILURE);
++			}
+ 			exit(EXIT_SUCCESS);
+ 		}
+ 		if (!strcmp(argument, "--keygen"))
+--- a/port/linux/src/port_config.c
++++ b/port/linux/src/port_config.c
+@@ -2321,6 +2321,7 @@
+ 	/* (a run that only answers its command line, halo --version, writes no
+ 	settings: the file read is left as it is) */
+ 	config_answer_only = config_argument("--help", NULL, 0) || config_argument("--version", NULL, 0) ||
++		config_argument("--extract-xiso", NULL, 0) ||
+ 		config_argument("--keygen", NULL, 0) || config_argument("--sign", NULL, 0) || config_probe_mode;
+ #endif
+ 	text = config_read_file(path, &size);
diff --git a/pkgs/by-name/op/opence-unwrapped/package.nix b/pkgs/by-name/op/opence-unwrapped/package.nix
new file mode 100644
index 000000000000..4b536a8ba4a9
--- /dev/null
+++ b/pkgs/by-name/op/opence-unwrapped/package.nix
@@ -0,0 +1,4 @@
+{ pkgsi686Linux }:
+
+# The engine stores pointers in 32-bit game structures, including on x86_64.
+pkgsi686Linux.callPackage ./unwrapped.nix { }
diff --git a/pkgs/by-name/op/opence-unwrapped/unwrapped.nix b/pkgs/by-name/op/opence-unwrapped/unwrapped.nix
new file mode 100644
index 000000000000..e96d868c69ed
--- /dev/null
+++ b/pkgs/by-name/op/opence-unwrapped/unwrapped.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  ninja,
+  python3,
+  runCommand,
+  sdl3,
+  versionCheckHook,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "opence-unwrapped";
+  version = "343";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  env.HALO_BUILD_NUMBER = finalAttrs.version;
+
+  src = fetchFromGitHub {
+    owner = "OpenCommunityEdition";
+    repo = "OpenCE";
+    tag = "build-${finalAttrs.version}";
+    hash = "sha256-ifGbx52ru8p7fWM1nT0JNixFaNLDjyKdN1/XWgI1aeE=";
+  };
+
+  patches = [ ./extract-xiso.patch ];
+
+  nativeBuildInputs = [
+    ninja
+    python3
+  ];
+
+  buildInputs = [ sdl3 ];
+
+  # The Xbox compatibility header redefines __inline to static inline, which
+  # conflicts with the extern inline functions in glibc's fortified headers.
+  hardeningDisable = [ "fortify" ];
+
+  postPatch = ''
+    # Use the architecture selected by stdenv. Upstream's --portable also
+    # downloads a Debian sysroot and builds its own SDL, which we do not need.
+    substituteInPlace tools/linux_build.py \
+      --replace-fail '"-march=native"' '""' \
+      --replace-fail '--target=i686-linux-gnu' '--target=${clangStdenv.hostPlatform.config}'
+
+    # Keep the release number, but let Nix manage updates for clients and servers.
+    substituteInPlace port/linux/src/updater.c \
+      --replace-fail 'HALO_BUILD_NUMBER <= 0' '1 /* Updates are managed by Nix. */'
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    python configure.py --linux-cc "$CC" --release --pgo=off --lto=off
+
+    runHook postConfigure
+  '';
+
+  ninjaFlags = [ "linux" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 build/linux/halo "$out/libexec/opence/halo"
+    install -m644 build/linux/{brokers,masters}.txt "$out/libexec/opence/"
+    mkdir -p "$out/bin"
+    ln -s ../libexec/opence/halo "$out/bin/opence"
+    install -Dm644 port/assets/icon/opence-icon-256.png \
+      "$out/share/icons/hicolor/256x256/apps/opence.png"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "build-"; };
+
+  meta = {
+    description = "Open source port of Halo: Combat Evolved for the original Xbox";
+    homepage = "https://github.com/OpenCommunityEdition/OpenCE";
+    changelog = "https://github.com/OpenCommunityEdition/OpenCE/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.ulysseszhan ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    mainProgram = "opence";
+  };
+})
diff --git a/pkgs/by-name/op/opence/launcher.sh b/pkgs/by-name/op/opence/launcher.sh
new file mode 100644
index 000000000000..fd2932c091bd
--- /dev/null
+++ b/pkgs/by-name/op/opence/launcher.sh
@@ -0,0 +1,15 @@
+#!@bash@
+
+set -euo pipefail
+
+export HALO_DATA_ROOT="${HALO_DATA_ROOT:-${XDG_DATA_HOME:-$HOME/.local/share}/opence}"
+export HALO_SAVE_ROOT="${HALO_SAVE_ROOT:-$HALO_DATA_ROOT/saves}"
+config_file="${HALO_CONFIG_FILE:-${XDG_CONFIG_HOME:-$HOME/.config}/opence/config.toml}"
+
+mkdir -p "$HALO_DATA_ROOT" "$HALO_SAVE_ROOT" "$(dirname -- "$config_file")"
+if [ ! -e "$HALO_DATA_ROOT/maps" ] || [ -L "$HALO_DATA_ROOT/maps" ]; then
+  ln -sfn @out@/share/opence/maps "$HALO_DATA_ROOT/maps"
+fi
+
+# OpenCE uses the first --config argument; keep the user's arguments first.
+exec @opence@ "$@" --config "$config_file"
diff --git a/pkgs/by-name/op/opence/package.nix b/pkgs/by-name/op/opence/package.nix
new file mode 100644
index 000000000000..cc6001446fb4
--- /dev/null
+++ b/pkgs/by-name/op/opence/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenvNoCC,
+  opence-unwrapped,
+  copyDesktopItems,
+  makeDesktopItem,
+  replaceVars,
+  runtimeShell,
+  image ? null,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "opence";
+  inherit (opence-unwrapped) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src =
+    if image != null then
+      image
+    else
+      throw ''
+        OpenCE requires an Xbox disc image of Halo: Combat Evolved.
+        Supply your own image with opence.override { image = /path/to/halo.iso; }.
+        The free engine is available separately as opence-unwrapped.
+      '';
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    opence-unwrapped
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "opence";
+      desktopName = "OpenCE";
+      comment = "Play Halo: Combat Evolved";
+      exec = "opence";
+      icon = "opence";
+      categories = [
+        "Game"
+        "ActionGame"
+      ];
+    })
+  ];
+
+  launcher = replaceVars ./launcher.sh {
+    bash = runtimeShell;
+    opence = lib.getExe opence-unwrapped;
+    out = null;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/opence"
+    opence --extract-xiso "$src" "$out/share/opence"
+    install -Dm755 "$launcher" "$out/bin/opence"
+    substituteInPlace "$out/bin/opence" --replace-fail '@out@' "$out"
+    cp -as ${opence-unwrapped}/share/icons "$out/share/icons"
+
+    runHook postInstall
+  '';
+
+  meta = opence-unwrapped.meta // {
+    license = lib.licenses.unfree;
+  };
+}
