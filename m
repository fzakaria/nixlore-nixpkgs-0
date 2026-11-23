From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] recomplauncher: init at 0.90.0-beta.68
Date: Mon, 23 Nov 2026 01:03:19 +0000
Message-ID: <591924.patch.5442f5c526be@nixpkgs.nixlore.dev>
In-Reply-To: <591924@nixpkgs.nixlore.dev>
References: <591924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591924/commits/5442f5c526becf91e9c7bcfb1586df74a04b783c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs recomplauncher-unwrapped in the Steam runtime environment, like
heroic, so the prebuilt games it downloads can run. umu-launcher is
included for Windows games through Proton, and vkbasalt for the
launcher's shader effects.

- RL_START_PATH is set to the wrapper, so game and Steam shortcuts
  start the wrapper instead of a store path.
- The Steam runtime sets GTK_IM_MODULE=xim. GTK's xim module only
  works on X11, so on Wayland the launcher lost its input method.
  The host's GTK_IM_MODULE is kept instead.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/re/recomplauncher/package.nix | 95 ++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/re/recomplauncher/package.nix

diff --git a/pkgs/by-name/re/recomplauncher/package.nix b/pkgs/by-name/re/recomplauncher/package.nix
new file mode 100644
index 000000000000..13500f3abbe7
--- /dev/null
+++ b/pkgs/by-name/re/recomplauncher/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  recomplauncher-unwrapped,
+  steam,
+  umu-launcher,
+  vkbasalt,
+  extraEnv ? { },
+  extraLibraries ? pkgs: [ ],
+  extraPkgs ? pkgs: [ ],
+}:
+
+steam.buildRuntimeEnv {
+  inherit (recomplauncher-unwrapped) version;
+  inherit extraEnv;
+
+  pname = "recomplauncher";
+
+  extraInstallCommands = ''
+    mkdir -p $out/share
+    ln -s ${recomplauncher-unwrapped}/share/applications $out/share
+    ln -s ${recomplauncher-unwrapped}/share/icons $out/share
+  '';
+
+  extraLibraries =
+    pkgs:
+    with pkgs;
+    [
+      alsa-lib
+      bzip2
+      curl
+      fontconfig
+      freetype
+      gtk3
+      libice
+      libpng
+      libpulseaudio
+      libsm
+      libx11
+      libxcursor
+      libxext
+      libxi
+      libxinerama
+      libxkbcommon
+      libxrandr
+      libxscrnsaver
+      openal
+      openssl
+      pipewire
+      sdl2-compat
+      sdl3
+      wayland
+      zlib
+      zstd
+    ]
+    ++ extraLibraries pkgs;
+
+  extraPkgs =
+    pkgs:
+    [
+      recomplauncher-unwrapped
+      umu-launcher
+      vkbasalt
+    ]
+    ++ extraPkgs pkgs;
+
+  # game shortcuts start the wrapper, not the store path
+  extraPreBwrapCmds = ''
+    if [ -z "''${RL_START_PATH:-}" ]; then
+      RL_START_PATH=$(command -v recomplauncher || printf '%s' "$0")
+      case "$RL_START_PATH" in
+        /*) ;;
+        *) RL_START_PATH="$PWD/$RL_START_PATH" ;;
+      esac
+      export RL_START_PATH
+    fi
+    export RL_HOST_GTK_IM_MODULE="''${GTK_IM_MODULE-}"
+  '';
+
+  # steam runtime forces GTK_IM_MODULE=xim
+  extraProfile = ''
+    if [ -n "$RL_HOST_GTK_IM_MODULE" ]; then
+      export GTK_IM_MODULE="$RL_HOST_GTK_IM_MODULE"
+    else
+      unset GTK_IM_MODULE
+    fi
+    unset RL_HOST_GTK_IM_MODULE
+  '';
+
+  privateTmp = false;
+  runScript = lib.getExe recomplauncher-unwrapped;
+
+  meta = recomplauncher-unwrapped.meta // {
+    platforms = [ "x86_64-linux" ];
+  };
+}
