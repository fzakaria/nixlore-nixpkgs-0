From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] steam,steam-unwrapped: address review comments
Date: Sat, 14 Mar 2026 20:40:28 +0000
Message-ID: <499915.patch.b394e00b2395@nixpkgs.nixlore.dev>
In-Reply-To: <499915@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915/commits/b394e00b23957779386817023306f0455178d22b
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/steam-unwrapped/update-darwin.py       |   6 +-
 pkgs/by-name/st/steam/darwin.nix              |   5 +-
 pkgs/by-name/st/steam/linux.nix               | 130 +----------------
 pkgs/by-name/st/steam/runtime-env.nix         | 132 ++++++++++++++++++
 4 files changed, 140 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/by-name/st/steam/runtime-env.nix

diff --git a/pkgs/by-name/st/steam-unwrapped/update-darwin.py b/pkgs/by-name/st/steam-unwrapped/update-darwin.py
index e5b46eaea20e..3e2b825a4f69 100755
--- a/pkgs/by-name/st/steam-unwrapped/update-darwin.py
+++ b/pkgs/by-name/st/steam-unwrapped/update-darwin.py
@@ -152,7 +152,11 @@ def _fetch_text(url: str) -> str:
 
 def _bootstrap_version_from_archive(archive_bytes: bytes) -> str:
     with zipfile.ZipFile(io.BytesIO(archive_bytes)) as archive:
-        return archive.read(VERSION_FILE).decode("utf-8").strip()
+        try:
+            return archive.read(VERSION_FILE).decode("utf-8").strip()
+        except KeyError as exc:
+            message = f"Archive did not contain {VERSION_FILE!r}"
+            raise UpdateError(message) from exc
 
 
 def _find_nix() -> str:
diff --git a/pkgs/by-name/st/steam/darwin.nix b/pkgs/by-name/st/steam/darwin.nix
index 16baac412fca..0362019a10bc 100644
--- a/pkgs/by-name/st/steam/darwin.nix
+++ b/pkgs/by-name/st/steam/darwin.nix
@@ -5,9 +5,6 @@
   ...
 }:
 
-let
-  linuxSteam = callPackage ./linux.nix { inherit steam-unwrapped; };
-in
 stdenvNoCC.mkDerivation {
   pname = "steam";
   inherit (steam-unwrapped) version meta;
@@ -27,6 +24,6 @@ stdenvNoCC.mkDerivation {
   '';
 
   passthru = {
-    inherit (linuxSteam) buildRuntimeEnv;
+    buildRuntimeEnv = callPackage ./runtime-env.nix { };
   };
 }
diff --git a/pkgs/by-name/st/steam/linux.nix b/pkgs/by-name/st/steam/linux.nix
index 910e4b5aadde..303ccef1d428 100644
--- a/pkgs/by-name/st/steam/linux.nix
+++ b/pkgs/by-name/st/steam/linux.nix
@@ -1,7 +1,7 @@
 {
+  callPackage,
   lib,
   steam-unwrapped,
-  buildFHSEnv,
   writeShellScript,
   extraPkgs ? pkgs: [ ], # extra packages to add to targetPkgs
   extraLibraries ? pkgs: [ ], # extra packages to add to multiPkgs
@@ -13,133 +13,7 @@
   privateTmp ? true, # if the steam bubblewrap should isolate /tmp
 }:
 let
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
-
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
+  buildRuntimeEnv = callPackage ./runtime-env.nix { };
 in
 buildRuntimeEnv {
   pname = "steam";
diff --git a/pkgs/by-name/st/steam/runtime-env.nix b/pkgs/by-name/st/steam/runtime-env.nix
new file mode 100644
index 000000000000..0b220f80ab64
--- /dev/null
+++ b/pkgs/by-name/st/steam/runtime-env.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  buildFHSEnv,
+}:
+
+{
+  extraPkgs ? pkgs: [ ],
+  extraLibraries ? pkgs: [ ],
+  extraProfile ? "",
+  extraPreBwrapCmds ? "",
+  extraBwrapArgs ? [ ],
+  extraEnv ? { },
+  privateTmp ? true,
+  ...
+}@args:
+
+buildFHSEnv (
+  (removeAttrs args [
+    "extraPkgs"
+    "extraLibraries"
+    "extraProfile"
+    "extraPreBwrapCmds"
+    "extraBwrapArgs"
+    "extraArgs"
+    "extraEnv"
+  ])
+  // {
+    inherit privateTmp;
+
+    multiArch = true;
+    includeClosures = true;
+
+    # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#command-line-tools
+    targetPkgs =
+      pkgs:
+      with pkgs;
+      [
+        bash
+        coreutils
+        file
+        lsb-release # not documented, called from Big Picture
+        pciutils # not documented, complains about lspci on startup
+        glibc_multi.bin
+        usbutils # not documented, complains about lsusb on startup (needed for the 'Enter VR Mode' button to appear)
+        xdg-utils # calls xdg-open occasionally
+        xz
+        zenity
+
+        # Steam expects it to be /sbin specifically
+        (pkgs.runCommand "sbin-ldconfig" { } ''
+          mkdir -p $out/sbin
+          ln -s /bin/ldconfig $out/sbin/ldconfig
+        '')
+
+        # crashes on startup if it can't find libx11 locale files
+        (pkgs.runCommand "xorg-locale" { } ''
+          mkdir -p $out
+          ln -s ${libx11}/share $out/share
+        '')
+      ]
+      ++ extraPkgs pkgs;
+
+    # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#shared-libraries
+    multiPkgs =
+      pkgs:
+      with pkgs;
+      [
+        glibc
+        libxcrypt
+        libGL
+
+        libdrm
+        libgbm
+        udev
+        libudev0-shim
+        libva
+        vulkan-loader
+
+        networkmanager
+        # not documented, used for network status things in Big Picture
+        # FIXME: figure out how to only build libnm?
+        libcap # not documented, required by srt-bwrap
+      ]
+      ++ extraLibraries pkgs;
+
+    profile = ''
+      # prevents log spam from SteamRT GTK trying to load host GIO modules
+      unset GIO_EXTRA_MODULES
+
+      # udev event notifications don't work reliably inside containers.
+      # SDL2 already tries to automatically detect flatpak and pressure-vessel
+      # and falls back to inotify-based discovery [1]. We make SDL2 do the
+      # same by telling it explicitly.
+      #
+      # [1] <https://github.com/libsdl-org/SDL/commit/8e2746cfb6e1f1a1da5088241a1440fd2535e321>
+      export SDL_JOYSTICK_DISABLE_UDEV=1
+
+      # This is needed for IME (e.g. iBus, fcitx5) to function correctly on non-CJK locales
+      # https://github.com/ValveSoftware/steam-for-linux/issues/781#issuecomment-2004757379
+      export GTK_IM_MODULE='xim'
+
+      # See https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#graphics-driver
+      export LIBGL_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
+      export __EGL_VENDOR_LIBRARY_DIRS=/run/opengl-driver/share/glvnd/egl_vendor.d:/run/opengl-driver-32/share/glvnd/egl_vendor.d
+      export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
+      export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
+
+      # Steam gets confused by the symlinks to bind mounts to symlinks /etc/localtime ends up being, so help it out.
+      # See also: https://github.com/flathub/com.valvesoftware.Steam/blob/28481f09f33c12b6ac7421d13af9ed1523c54ec4/steam_wrapper/steam_wrapper.py#L160
+      if [ -z ''${TZ+x} ]; then
+        new_TZ="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')"
+        if [ $? -eq 0 ]; then
+          export TZ="$new_TZ"
+        fi
+      fi
+
+      set -a
+      ${lib.toShellVars extraEnv}
+      set +a
+
+      ${extraProfile}
+    '';
+
+    inherit extraPreBwrapCmds;
+
+    extraBwrapArgs = [
+      # Steam will dump crash reports here, make those more accessible
+      "--bind-try /tmp/dumps /tmp/dumps"
+    ]
+    ++ extraBwrapArgs;
+  }
+)
