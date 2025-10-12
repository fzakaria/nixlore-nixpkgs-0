From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armagetronad, armagetronad-dedicated: move to by-name, modernize
Date: Sun, 12 Oct 2025 15:40:14 +0000
Message-ID: <451379.patch.c87380f3742f@nixpkgs.nixlore.dev>
In-Reply-To: <451379@nixpkgs.nixlore.dev>
References: <451379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451379/commits/c87380f3742fdc07ee293c7a8ffe4991148dc08e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ar/armagetronad-dedicated/package.nix     |   7 +
 pkgs/by-name/ar/armagetronad/package.nix      | 261 ++++++++++++++++++
 pkgs/games/armagetronad/default.nix           | 261 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 4 files changed, 268 insertions(+), 265 deletions(-)
 create mode 100644 pkgs/by-name/ar/armagetronad-dedicated/package.nix
 create mode 100644 pkgs/by-name/ar/armagetronad/package.nix
 delete mode 100644 pkgs/games/armagetronad/default.nix

diff --git a/pkgs/by-name/ar/armagetronad-dedicated/package.nix b/pkgs/by-name/ar/armagetronad-dedicated/package.nix
new file mode 100644
index 000000000000..67aa20cb7210
--- /dev/null
+++ b/pkgs/by-name/ar/armagetronad-dedicated/package.nix
@@ -0,0 +1,7 @@
+{
+  armagetronad,
+}:
+
+armagetronad.override {
+  dedicatedServer = true;
+}
diff --git a/pkgs/by-name/ar/armagetronad/package.nix b/pkgs/by-name/ar/armagetronad/package.nix
new file mode 100644
index 000000000000..f814aad03c33
--- /dev/null
+++ b/pkgs/by-name/ar/armagetronad/package.nix
@@ -0,0 +1,261 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoconf,
+  automake,
+  gnum4,
+  pkg-config,
+  bison,
+  python3,
+  which,
+  boost,
+  ftgl,
+  freetype,
+  glew,
+  SDL,
+  SDL_image,
+  SDL_mixer,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  libGL,
+  libGLU,
+  libpng,
+  libX11,
+  libxml2,
+  protobuf,
+  xvfb-run,
+  gnugrep,
+  nixosTests,
+  dedicatedServer ? false,
+}:
+
+let
+  latestVersionMajor = "0.2.9";
+  unstableVersionMajor = "0.4";
+
+  srcs =
+    let
+      fetchArmagetron =
+        rev: hash:
+        fetchFromGitLab {
+          owner = "armagetronad";
+          repo = "armagetronad";
+          inherit rev hash;
+        };
+    in
+    {
+      # https://gitlab.com/armagetronad/armagetronad/-/tags
+      ${latestVersionMajor} =
+        let
+          version = "${latestVersionMajor}.2.3";
+          rev = "v${version}";
+          hash = "sha256-lfYJ3luGK9hB0aiiBiJIqq5ddANqGaVtKXckbo4fl2g=";
+        in
+        dedicatedServer: {
+          inherit version;
+          src = fetchArmagetron rev hash;
+          extraBuildInputs = lib.optionals (!dedicatedServer) [
+            libGL
+            libGLU
+            libX11
+            libpng
+            SDL
+            SDL_image
+            SDL_mixer
+          ];
+        };
+
+      # https://gitlab.com/armagetronad/armagetronad/-/commits/trunk/?ref_type=heads
+      ${unstableVersionMajor} =
+        let
+          rev = "813b684ab0de8ee9737c9fc1f9b90ba0543dd418";
+          hash = "sha256-01jWE9rSBJn+JS8p8LTFqIGquOY1avXsAZnfYfo5pPk=";
+        in
+        dedicatedServer: {
+          version = "${unstableVersionMajor}-${builtins.substring 0 8 rev}";
+          src = fetchArmagetron rev hash;
+          extraBuildInputs = [
+            protobuf
+            boost
+          ]
+          ++ lib.optionals (!dedicatedServer) [
+            glew
+            ftgl
+            freetype
+            libGL
+            libGLU
+            libX11
+            SDL2
+            SDL2_image
+            SDL2_mixer
+          ];
+          extraNativeBuildInputs = [ bison ];
+        };
+
+      # https://gitlab.com/armagetronad/armagetronad/-/commits/hack-0.2.8-sty+ct+ap/?ref_type=heads
+      "${latestVersionMajor}-sty+ct+ap" =
+        let
+          rev = "5a17cc9fb6e1e27a358711afbd745ae54d4a8c60";
+          hash = "sha256-111C1j/hSaASGcvYy3//TyHs4Z+3fuiOvCmtcWLdFd4=";
+        in
+        dedicatedServer: {
+          version = "${latestVersionMajor}-sty+ct+ap-${builtins.substring 0 8 rev}";
+          src = fetchArmagetron rev hash;
+          extraBuildInputs = lib.optionals (!dedicatedServer) [
+            libGL
+            libGLU
+            libX11
+            libpng
+            SDL
+            SDL_image
+            SDL_mixer
+          ];
+        };
+    };
+
+  # Creates an Armagetron build. Takes a function returning build inputs for a particular value of dedicatedServer.
+  mkArmagetron =
+    fn: dedicatedServer:
+    let
+      # Compute the build params.
+      resolvedParams = fn dedicatedServer;
+
+      # Figure out the binary name depending on whether this is a dedicated server.
+      mainProgram = if dedicatedServer then "armagetronad-dedicated" else "armagetronad";
+
+      # Split the version into the major and minor parts
+      versionParts = lib.splitString "-" resolvedParams.version;
+      splitVersion = lib.splitVersion (builtins.elemAt versionParts 0);
+      majorVersion = builtins.concatStringsSep "." (lib.lists.take 2 splitVersion);
+
+      minorVersionPart =
+        parts: sep: expectedSize:
+        if builtins.length parts > expectedSize then
+          sep + (builtins.concatStringsSep sep (lib.lists.drop expectedSize parts))
+        else
+          "";
+
+      minorVersion =
+        (minorVersionPart splitVersion "." 2) + (minorVersionPart versionParts "-" 1) + "-nixpkgs";
+    in
+    stdenv.mkDerivation {
+      pname = mainProgram;
+      inherit (resolvedParams) version src;
+
+      # Build works fine; install has a race.
+      enableParallelBuilding = true;
+      enableParallelInstalling = false;
+
+      preConfigure = ''
+        patchShebangs .
+
+        # Create the version.
+        echo "${majorVersion}" > major_version
+        echo "${minorVersion}" > minor_version
+
+        echo "Bootstrapping version: $(<major_version)$(<minor_version)" >&2
+        ./bootstrap.sh
+      '';
+
+      configureFlags = [
+        "--enable-automakedefaults"
+        "--enable-authentication"
+        "--disable-memmanager"
+        "--disable-useradd"
+        "--disable-initscripts"
+        "--disable-etc"
+        "--disable-uninstall"
+        "--disable-sysinstall"
+      ]
+      ++ lib.optional dedicatedServer "--enable-dedicated"
+      ++ lib.optional (!dedicatedServer) "--enable-music";
+
+      buildInputs =
+        lib.singleton (libxml2.override { enableHttp = true; }) ++ (resolvedParams.extraBuildInputs or [ ]);
+
+      nativeBuildInputs = [
+        autoconf
+        automake
+        gnum4
+        pkg-config
+        which
+        python3
+      ]
+      ++ (resolvedParams.extraNativeBuildInputs or [ ]);
+
+      nativeInstallCheckInputs = [
+        gnugrep
+      ]
+      ++ lib.optional (!dedicatedServer) xvfb-run
+      ++ (resolvedParams.extraNativeInstallCheckInputs or [ ]);
+
+      postInstall = lib.optionalString (!dedicatedServer) ''
+        mkdir -p $out/share/{applications,icons/hicolor}
+        ln -s $out/share/games/armagetronad/desktop/armagetronad*.desktop $out/share/applications/
+        ln -s $out/share/games/armagetronad/desktop/icons $out/share/icons/hicolor
+      '';
+
+      doInstallCheck = true;
+
+      installCheckPhase = ''
+        export XDG_RUNTIME_DIR=/tmp
+        bin="$out/bin/${mainProgram}"
+        if command -v xvfb-run &>/dev/null; then
+          run="xvfb-run $bin"
+        else
+          run="$bin"
+        fi
+        echo "Checking game info:" >&2
+        version="$($run --version || true)"
+        echo "  - Version: $version" >&2
+        prefix="$($run --prefix || true)"
+        echo "  - Prefix: $prefix" >&2
+        rubber="$(($run --doc || true) | grep -m1 CYCLE_RUBBER)"
+        echo "  - Docstring: $rubber" >&2
+
+        if [[ "$version" != *"${resolvedParams.version}"* ]] || \
+           [ "$prefix" != "$out" ] || \
+           [[ ! "$rubber" =~ ^CYCLE_RUBBER[[:space:]]+Niceness[[:space:]]factor ]]; then
+          echo "Something didn't match. :-(" >&2
+          exit 1
+        else
+          echo "Everything is ok." >&2
+        fi
+      '';
+
+      passthru =
+        if dedicatedServer then
+          {
+            # No passthru, end of the line.
+            # https://www.youtube.com/watch?v=NOMa56y_Was
+          }
+        else if (resolvedParams.version != (srcs.${latestVersionMajor} dedicatedServer).version) then
+          {
+            # Allow a "dedicated" passthru for versions other than the default.
+            dedicated = mkArmagetron fn true;
+          }
+        else
+          (lib.mapAttrs (name: value: mkArmagetron value dedicatedServer) (
+            lib.filterAttrs (
+              name: value: (value dedicatedServer).version != (srcs.${latestVersionMajor} dedicatedServer).version
+            ) srcs
+          ))
+          // {
+            # Allow both a "dedicated" passthru and a passthru for all the options other than the latest version, which this is.
+            dedicated = mkArmagetron fn true;
+            tests.armagetronad = nixosTests.armagetronad;
+          };
+
+      meta = {
+        inherit mainProgram;
+        homepage = "https://www.armagetronad.org";
+        description = "Multiplayer networked arcade racing game in 3D similar to Tron";
+        maintainers = with lib.maintainers; [ numinit ];
+        license = lib.licenses.gpl2Plus;
+        platforms = lib.platforms.linux;
+      };
+    };
+in
+mkArmagetron srcs.${latestVersionMajor} dedicatedServer
diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
deleted file mode 100644
index c42be9aed44c..000000000000
--- a/pkgs/games/armagetronad/default.nix
+++ /dev/null
@@ -1,261 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  autoconf,
-  automake,
-  gnum4,
-  pkg-config,
-  bison,
-  python3,
-  which,
-  boost,
-  ftgl,
-  freetype,
-  glew,
-  SDL,
-  SDL_image,
-  SDL_mixer,
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  libGL,
-  libGLU,
-  libpng,
-  libX11,
-  libxml2,
-  protobuf,
-  xvfb-run,
-  gnugrep,
-  nixosTests,
-  dedicatedServer ? false,
-}:
-
-let
-  latestVersionMajor = "0.2.9";
-  unstableVersionMajor = "0.4";
-
-  srcs =
-    let
-      fetchArmagetron =
-        rev: hash:
-        fetchFromGitLab {
-          owner = "armagetronad";
-          repo = "armagetronad";
-          inherit rev hash;
-        };
-    in
-    {
-      # https://gitlab.com/armagetronad/armagetronad/-/tags
-      ${latestVersionMajor} =
-        let
-          version = "${latestVersionMajor}.2.3";
-          rev = "v${version}";
-          hash = "sha256-lfYJ3luGK9hB0aiiBiJIqq5ddANqGaVtKXckbo4fl2g=";
-        in
-        dedicatedServer: {
-          inherit version;
-          src = fetchArmagetron rev hash;
-          extraBuildInputs = lib.optionals (!dedicatedServer) [
-            libGL
-            libGLU
-            libX11
-            libpng
-            SDL
-            SDL_image
-            SDL_mixer
-          ];
-        };
-
-      # https://gitlab.com/armagetronad/armagetronad/-/commits/trunk/?ref_type=heads
-      ${unstableVersionMajor} =
-        let
-          rev = "813b684ab0de8ee9737c9fc1f9b90ba0543dd418";
-          hash = "sha256-01jWE9rSBJn+JS8p8LTFqIGquOY1avXsAZnfYfo5pPk=";
-        in
-        dedicatedServer: {
-          version = "${unstableVersionMajor}-${builtins.substring 0 8 rev}";
-          src = fetchArmagetron rev hash;
-          extraBuildInputs = [
-            protobuf
-            boost
-          ]
-          ++ lib.optionals (!dedicatedServer) [
-            glew
-            ftgl
-            freetype
-            libGL
-            libGLU
-            libX11
-            SDL2
-            SDL2_image
-            SDL2_mixer
-          ];
-          extraNativeBuildInputs = [ bison ];
-        };
-
-      # https://gitlab.com/armagetronad/armagetronad/-/commits/hack-0.2.8-sty+ct+ap/?ref_type=heads
-      "${latestVersionMajor}-sty+ct+ap" =
-        let
-          rev = "5a17cc9fb6e1e27a358711afbd745ae54d4a8c60";
-          hash = "sha256-111C1j/hSaASGcvYy3//TyHs4Z+3fuiOvCmtcWLdFd4=";
-        in
-        dedicatedServer: {
-          version = "${latestVersionMajor}-sty+ct+ap-${builtins.substring 0 8 rev}";
-          src = fetchArmagetron rev hash;
-          extraBuildInputs = lib.optionals (!dedicatedServer) [
-            libGL
-            libGLU
-            libX11
-            libpng
-            SDL
-            SDL_image
-            SDL_mixer
-          ];
-        };
-    };
-
-  # Creates an Armagetron build. Takes a function returning build inputs for a particular value of dedicatedServer.
-  mkArmagetron =
-    fn: dedicatedServer:
-    let
-      # Compute the build params.
-      resolvedParams = fn dedicatedServer;
-
-      # Figure out the binary name depending on whether this is a dedicated server.
-      mainProgram = if dedicatedServer then "armagetronad-dedicated" else "armagetronad";
-
-      # Split the version into the major and minor parts
-      versionParts = lib.splitString "-" resolvedParams.version;
-      splitVersion = lib.splitVersion (builtins.elemAt versionParts 0);
-      majorVersion = builtins.concatStringsSep "." (lib.lists.take 2 splitVersion);
-
-      minorVersionPart =
-        parts: sep: expectedSize:
-        if builtins.length parts > expectedSize then
-          sep + (builtins.concatStringsSep sep (lib.lists.drop expectedSize parts))
-        else
-          "";
-
-      minorVersion =
-        (minorVersionPart splitVersion "." 2) + (minorVersionPart versionParts "-" 1) + "-nixpkgs";
-    in
-    stdenv.mkDerivation {
-      pname = mainProgram;
-      inherit (resolvedParams) version src;
-
-      # Build works fine; install has a race.
-      enableParallelBuilding = true;
-      enableParallelInstalling = false;
-
-      preConfigure = ''
-        patchShebangs .
-
-        # Create the version.
-        echo "${majorVersion}" > major_version
-        echo "${minorVersion}" > minor_version
-
-        echo "Bootstrapping version: $(<major_version)$(<minor_version)" >&2
-        ./bootstrap.sh
-      '';
-
-      configureFlags = [
-        "--enable-automakedefaults"
-        "--enable-authentication"
-        "--disable-memmanager"
-        "--disable-useradd"
-        "--disable-initscripts"
-        "--disable-etc"
-        "--disable-uninstall"
-        "--disable-sysinstall"
-      ]
-      ++ lib.optional dedicatedServer "--enable-dedicated"
-      ++ lib.optional (!dedicatedServer) "--enable-music";
-
-      buildInputs =
-        lib.singleton (libxml2.override { enableHttp = true; }) ++ (resolvedParams.extraBuildInputs or [ ]);
-
-      nativeBuildInputs = [
-        autoconf
-        automake
-        gnum4
-        pkg-config
-        which
-        python3
-      ]
-      ++ (resolvedParams.extraNativeBuildInputs or [ ]);
-
-      nativeInstallCheckInputs = [
-        gnugrep
-      ]
-      ++ lib.optional (!dedicatedServer) xvfb-run
-      ++ (resolvedParams.extraNativeInstallCheckInputs or [ ]);
-
-      postInstall = lib.optionalString (!dedicatedServer) ''
-        mkdir -p $out/share/{applications,icons/hicolor}
-        ln -s $out/share/games/armagetronad/desktop/armagetronad*.desktop $out/share/applications/
-        ln -s $out/share/games/armagetronad/desktop/icons $out/share/icons/hicolor
-      '';
-
-      doInstallCheck = true;
-
-      installCheckPhase = ''
-        export XDG_RUNTIME_DIR=/tmp
-        bin="$out/bin/${mainProgram}"
-        if command -v xvfb-run &>/dev/null; then
-          run="xvfb-run $bin"
-        else
-          run="$bin"
-        fi
-        echo "Checking game info:" >&2
-        version="$($run --version || true)"
-        echo "  - Version: $version" >&2
-        prefix="$($run --prefix || true)"
-        echo "  - Prefix: $prefix" >&2
-        rubber="$(($run --doc || true) | grep -m1 CYCLE_RUBBER)"
-        echo "  - Docstring: $rubber" >&2
-
-        if [[ "$version" != *"${resolvedParams.version}"* ]] || \
-           [ "$prefix" != "$out" ] || \
-           [[ ! "$rubber" =~ ^CYCLE_RUBBER[[:space:]]+Niceness[[:space:]]factor ]]; then
-          echo "Something didn't match. :-(" >&2
-          exit 1
-        else
-          echo "Everything is ok." >&2
-        fi
-      '';
-
-      passthru =
-        if dedicatedServer then
-          {
-            # No passthru, end of the line.
-            # https://www.youtube.com/watch?v=NOMa56y_Was
-          }
-        else if (resolvedParams.version != (srcs.${latestVersionMajor} dedicatedServer).version) then
-          {
-            # Allow a "dedicated" passthru for versions other than the default.
-            dedicated = mkArmagetron fn true;
-          }
-        else
-          (lib.mapAttrs (name: value: mkArmagetron value dedicatedServer) (
-            lib.filterAttrs (
-              name: value: (value dedicatedServer).version != (srcs.${latestVersionMajor} dedicatedServer).version
-            ) srcs
-          ))
-          // {
-            # Allow both a "dedicated" passthru and a passthru for all the options other than the latest version, which this is.
-            dedicated = mkArmagetron fn true;
-            tests.armagetronad = nixosTests.armagetronad;
-          };
-
-      meta = with lib; {
-        inherit mainProgram;
-        homepage = "https://www.armagetronad.org";
-        description = "Multiplayer networked arcade racing game in 3D similar to Tron";
-        maintainers = with maintainers; [ numinit ];
-        license = licenses.gpl2Plus;
-        platforms = platforms.linux;
-      };
-    };
-in
-mkArmagetron srcs.${latestVersionMajor} dedicatedServer
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aae412a71ab2..6e9801e7421c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13288,10 +13288,6 @@ with pkgs;
   anki-bin = callPackage ../games/anki/bin.nix { };
   anki-sync-server = callPackage ../games/anki/sync-server.nix { };
 
-  armagetronad = callPackage ../games/armagetronad { };
-
-  armagetronad-dedicated = callPackage ../games/armagetronad { dedicatedServer = true; };
-
   art = callPackage ../by-name/ar/art/package.nix {
     fftw = fftwSinglePrec;
   };
