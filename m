From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] gamemode: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:30 +0000
Message-ID: <483842.patch.fd9de9d55f78@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/fd9de9d55f78d14746b22c3b430fe38e78a4980d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ga/gamemode/package.nix          | 117 ++++++++++++++++++
 .../ga/gamemode/preload-nix-workaround.patch  |  12 ++
 pkgs/tools/games/gamemode/default.nix         | 117 ------------------
 .../gamemode/preload-nix-workaround.patch     |  12 --
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 129 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/by-name/ga/gamemode/package.nix
 create mode 100644 pkgs/by-name/ga/gamemode/preload-nix-workaround.patch
 delete mode 100644 pkgs/tools/games/gamemode/default.nix
 delete mode 100644 pkgs/tools/games/gamemode/preload-nix-workaround.patch

diff --git a/pkgs/by-name/ga/gamemode/package.nix b/pkgs/by-name/ga/gamemode/package.nix
new file mode 100644
index 000000000000..ed512d32f76a
--- /dev/null
+++ b/pkgs/by-name/ga/gamemode/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkgsi686Linux,
+  makeWrapper,
+  meson,
+  ninja,
+  pkg-config,
+  dbus,
+  inih,
+  systemd,
+  appstream,
+  findutils,
+  gawk,
+  procps,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gamemode";
+  version = "1.8.2";
+
+  src = fetchFromGitHub {
+    owner = "FeralInteractive";
+    repo = "gamemode";
+    tag = finalAttrs.version;
+    hash = "sha256-V0rewbSVOGFqJqXyCz4jXpuDM0EfjdkpGPl+WdDwI5I=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+    "man"
+  ];
+
+  patches = [
+    # Add @libraryPath@ template variable to fix loading the PRELOAD library
+    ./preload-nix-workaround.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace data/gamemoderun \
+      --subst-var-by libraryPath ${
+        lib.makeLibraryPath (
+          [
+            (placeholder "lib")
+          ]
+          ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [
+            # Support wrapping 32bit applications on a 64bit linux system
+            pkgsi686Linux.gamemode.lib
+          ]
+        )
+      }
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    inih
+    systemd
+  ];
+
+  mesonFlags = [
+    "-Dwith-pam-limits-dir=etc/security/limits.d"
+    "-Dwith-systemd-user-unit-dir=lib/systemd/user"
+    "-Dwith-systemd-group-dir=lib/sysusers.d"
+
+    # The meson builder installs internal executables to $lib/lib by
+    # default, but they should be installed to "$out". It's also more
+    # appropriate to install these executables under a libexec
+    # directory instead of lib.
+    "--libexecdir=libexec"
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [
+    appstream
+  ];
+
+  postFixup = ''
+    # Add $lib/lib to gamemoded & gamemode-simulate-game's rpath since
+    # they use dlopen to load libgamemode. Can't use makeWrapper since
+    # it would break the security wrapper in the NixOS module.
+    for bin in "$out/bin/gamemoded" "$out/bin/gamemode-simulate-game"; do
+      patchelf --set-rpath "$lib/lib:$(patchelf --print-rpath "$bin")" "$bin"
+    done
+
+    wrapProgram "$out/bin/gamemodelist" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          findutils
+          gawk
+          procps
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Optimise Linux system performance on demand";
+    homepage = "https://feralinteractive.github.io/gamemode";
+    changelog = "https://github.com/FeralInteractive/gamemode/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kira-bruneau ];
+    platforms = lib.platforms.linux;
+    mainProgram = "gamemoderun"; # Requires NixOS module to run
+  };
+})
diff --git a/pkgs/by-name/ga/gamemode/preload-nix-workaround.patch b/pkgs/by-name/ga/gamemode/preload-nix-workaround.patch
new file mode 100644
index 000000000000..06989ff984ab
--- /dev/null
+++ b/pkgs/by-name/ga/gamemode/preload-nix-workaround.patch
@@ -0,0 +1,12 @@
+diff --git a/data/gamemoderun b/data/gamemoderun
+index 573b3e4..6f2799e 100755
+--- a/data/gamemoderun
++++ b/data/gamemoderun
+@@ -5,5 +5,6 @@ GAMEMODEAUTO_NAME="libgamemodeauto.so.0"
+ 
+ # ld will find the right path to load the library, including for 32-bit apps.
+ LD_PRELOAD="${GAMEMODEAUTO_NAME}${LD_PRELOAD:+:$LD_PRELOAD}"
++LD_LIBRARY_PATH="@libraryPath@${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
+ 
+-exec env LD_PRELOAD="${LD_PRELOAD}" $GAMEMODERUNEXEC "$@"
++exec env LD_PRELOAD="${LD_PRELOAD}" LD_LIBRARY_PATH="${LD_LIBRARY_PATH}" $GAMEMODERUNEXEC "$@"
diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
deleted file mode 100644
index 45122bf701b0..000000000000
--- a/pkgs/tools/games/gamemode/default.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libgamemode32,
-  makeWrapper,
-  meson,
-  ninja,
-  pkg-config,
-  dbus,
-  inih,
-  systemd,
-  appstream,
-  findutils,
-  gawk,
-  procps,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gamemode";
-  version = "1.8.2";
-
-  src = fetchFromGitHub {
-    owner = "FeralInteractive";
-    repo = "gamemode";
-    tag = finalAttrs.version;
-    hash = "sha256-V0rewbSVOGFqJqXyCz4jXpuDM0EfjdkpGPl+WdDwI5I=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "lib"
-    "man"
-  ];
-
-  patches = [
-    # Add @libraryPath@ template variable to fix loading the PRELOAD library
-    ./preload-nix-workaround.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace data/gamemoderun \
-      --subst-var-by libraryPath ${
-        lib.makeLibraryPath (
-          [
-            (placeholder "lib")
-          ]
-          ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [
-            # Support wrapping 32bit applications on a 64bit linux system
-            libgamemode32
-          ]
-        )
-      }
-  '';
-
-  nativeBuildInputs = [
-    makeWrapper
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    dbus
-    inih
-    systemd
-  ];
-
-  mesonFlags = [
-    "-Dwith-pam-limits-dir=etc/security/limits.d"
-    "-Dwith-systemd-user-unit-dir=lib/systemd/user"
-    "-Dwith-systemd-group-dir=lib/sysusers.d"
-
-    # The meson builder installs internal executables to $lib/lib by
-    # default, but they should be installed to "$out". It's also more
-    # appropriate to install these executables under a libexec
-    # directory instead of lib.
-    "--libexecdir=libexec"
-  ];
-
-  doCheck = true;
-  nativeCheckInputs = [
-    appstream
-  ];
-
-  postFixup = ''
-    # Add $lib/lib to gamemoded & gamemode-simulate-game's rpath since
-    # they use dlopen to load libgamemode. Can't use makeWrapper since
-    # it would break the security wrapper in the NixOS module.
-    for bin in "$out/bin/gamemoded" "$out/bin/gamemode-simulate-game"; do
-      patchelf --set-rpath "$lib/lib:$(patchelf --print-rpath "$bin")" "$bin"
-    done
-
-    wrapProgram "$out/bin/gamemodelist" \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          findutils
-          gawk
-          procps
-        ]
-      }
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Optimise Linux system performance on demand";
-    homepage = "https://feralinteractive.github.io/gamemode";
-    changelog = "https://github.com/FeralInteractive/gamemode/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ kira-bruneau ];
-    platforms = lib.platforms.linux;
-    mainProgram = "gamemoderun"; # Requires NixOS module to run
-  };
-})
diff --git a/pkgs/tools/games/gamemode/preload-nix-workaround.patch b/pkgs/tools/games/gamemode/preload-nix-workaround.patch
deleted file mode 100644
index 06989ff984ab..000000000000
--- a/pkgs/tools/games/gamemode/preload-nix-workaround.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/data/gamemoderun b/data/gamemoderun
-index 573b3e4..6f2799e 100755
---- a/data/gamemoderun
-+++ b/data/gamemoderun
-@@ -5,5 +5,6 @@ GAMEMODEAUTO_NAME="libgamemodeauto.so.0"
- 
- # ld will find the right path to load the library, including for 32-bit apps.
- LD_PRELOAD="${GAMEMODEAUTO_NAME}${LD_PRELOAD:+:$LD_PRELOAD}"
-+LD_LIBRARY_PATH="@libraryPath@${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
- 
--exec env LD_PRELOAD="${LD_PRELOAD}" $GAMEMODERUNEXEC "$@"
-+exec env LD_PRELOAD="${LD_PRELOAD}" LD_LIBRARY_PATH="${LD_LIBRARY_PATH}" $GAMEMODERUNEXEC "$@"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd37e2aebe15..ca13df5fe111 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -991,10 +991,6 @@ with pkgs;
 
   dehinter = with python3Packages; toPythonApplication dehinter;
 
-  gamemode = callPackage ../tools/games/gamemode {
-    libgamemode32 = pkgsi686Linux.gamemode.lib;
-  };
-
   gamescope-wsi = callPackage ../by-name/ga/gamescope/package.nix {
     enableExecutable = false;
     enableWsi = true;
