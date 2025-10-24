From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ghostty: merge with `ghostty-bin`
Date: Fri, 24 Oct 2025 07:04:44 +0000
Message-ID: <455142.patch.ad4a0209a261@nixpkgs.nixlore.dev>
In-Reply-To: <455142@nixpkgs.nixlore.dev>
References: <455142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455142/commits/ad4a0209a261063739c7e6ba80c5f4e6531f4916
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes usage a bit easier, with an enforced, consistent API
regardless of platform
---
 pkgs/by-name/gh/ghostty-bin/package.nix | 116 -------------
 pkgs/by-name/gh/ghostty/dmg.nix         |  94 ++++++++++
 pkgs/by-name/gh/ghostty/package.nix     | 218 +++++-------------------
 pkgs/by-name/gh/ghostty/source.nix      | 168 ++++++++++++++++++
 pkgs/by-name/gh/ghostty/update.nu       |   6 +-
 pkgs/top-level/aliases.nix              |   1 +
 6 files changed, 304 insertions(+), 299 deletions(-)
 delete mode 100644 pkgs/by-name/gh/ghostty-bin/package.nix
 create mode 100644 pkgs/by-name/gh/ghostty/dmg.nix
 create mode 100644 pkgs/by-name/gh/ghostty/source.nix

diff --git a/pkgs/by-name/gh/ghostty-bin/package.nix b/pkgs/by-name/gh/ghostty-bin/package.nix
deleted file mode 100644
index 597e81d8cf4f..000000000000
--- a/pkgs/by-name/gh/ghostty-bin/package.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  _7zz,
-  fetchurl,
-  makeBinaryWrapper,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "ghostty-bin";
-  version = "1.2.3";
-
-  src = fetchurl {
-    url = "https://release.files.ghostty.org/${finalAttrs.version}/Ghostty.dmg";
-    hash = "sha256-817pHxFuKAJ6ufje9FCYx1dbRLQH/4g6Lc0phcSDIGs=";
-  };
-
-  sourceRoot = ".";
-
-  # otherwise fails to unpack with:
-  # ERROR: Dangerous link path was ignored : Ghostty.app/Contents/Resources/terminfo/67/ghostty : ../78/xterm-ghostty
-  unpackPhase = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-    runHook preUnpack
-    7zz -snld x $src
-    runHook postUnpack
-  '';
-
-  nativeBuildInputs = [
-    _7zz
-    makeBinaryWrapper
-  ];
-
-  postInstall = ''
-    mkdir -p $out/Applications
-    mv Ghostty.app $out/Applications/
-    makeWrapper $out/Applications/Ghostty.app/Contents/MacOS/ghostty $out/bin/ghostty
-  '';
-
-  /**
-     Ghostty really likes all of it's resources to be in the same directory, so link them back after we split them
-
-     - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/os/resourcesdir.zig#L11-L52
-     - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L745-L750
-     - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L818-L834
-
-     terminfo and shell integration should also be installable on remote machines
-
-     ```nix
-     { pkgs, ... }: {
-       environment.systemPackages = [ pkgs.ghostty.terminfo ];
-
-       programs.bash = {
-         interactiveShellInit = ''
-           if [[ "$TERM" == "xterm-ghostty" ]]; then
-             builtin source ${pkgs.ghostty.shell_integration}/bash/ghostty.bash
-           fi
-         '';
-       };
-     }
-     ```
-
-     On linux we can move the original files and make symlinks to them
-     but on darwin (when using the .app bundle) we need to copy the files
-     in order to maintain signed integrity
-  */
-  resourceDir = "${placeholder "out"}/Applications/Ghostty.app/Contents/Resources";
-  postFixup = ''
-    mkdir -p $terminfo/share
-    cp -r $resourceDir/terminfo $terminfo/share/terminfo
-
-    cp -r $resourceDir/ghostty/shell-integration $shell_integration
-
-    cp -r $resourceDir/vim/vimfiles $vim
-  '';
-
-  # Usually the multiple-outputs hook would take care of this, but
-  # our manpages are in the .app bundle
-  preFixup = ''
-    mkdir -p $man/share
-    cp -r $resourceDir/man $man/share/man
-  '';
-
-  outputs = [
-    "out"
-    "man"
-    "shell_integration"
-    "terminfo"
-    "vim"
-  ];
-
-  meta = {
-    description = "Fast, native, feature-rich terminal emulator pushing modern features";
-    longDescription = ''
-      Ghostty is a terminal emulator that differentiates itself by being
-      fast, feature-rich, and native. While there are many excellent terminal
-      emulators available, they all force you to choose between speed,
-      features, or native UIs. Ghostty provides all three.
-    '';
-    homepage = "https://ghostty.org/";
-    downloadPage = "https://ghostty.org/download";
-    changelog = "https://ghostty.org/docs/install/release-notes/${
-      builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
-    }";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Enzime ];
-    mainProgram = "ghostty";
-    outputsToInstall = [
-      "out"
-      "man"
-      "shell_integration"
-      "terminfo"
-    ];
-    platforms = lib.platforms.darwin;
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-})
diff --git a/pkgs/by-name/gh/ghostty/dmg.nix b/pkgs/by-name/gh/ghostty/dmg.nix
new file mode 100644
index 000000000000..d93c4ea0d8e2
--- /dev/null
+++ b/pkgs/by-name/gh/ghostty/dmg.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenvNoCC,
+  _7zz,
+  fetchurl,
+  makeBinaryWrapper,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ghostty-dmg";
+  version = "1.2.3";
+
+  src = fetchurl {
+    url = "https://release.files.ghostty.org/${finalAttrs.version}/Ghostty.dmg";
+    hash = "sha256-817pHxFuKAJ6ufje9FCYx1dbRLQH/4g6Lc0phcSDIGs=";
+  };
+
+  sourceRoot = ".";
+
+  # otherwise fails to unpack with:
+  # ERROR: Dangerous link path was ignored : Ghostty.app/Contents/Resources/terminfo/67/ghostty : ../78/xterm-ghostty
+  unpackPhase = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+    runHook preUnpack
+    7zz -snld x $src
+    runHook postUnpack
+  '';
+
+  nativeBuildInputs = [
+    _7zz
+    makeBinaryWrapper
+  ];
+
+  postInstall = ''
+    mkdir -p $out/Applications
+    mv Ghostty.app $out/Applications/
+    makeWrapper $out/Applications/Ghostty.app/Contents/MacOS/ghostty $out/bin/ghostty
+  '';
+
+  /**
+     Ghostty really likes all of it's resources to be in the same directory, so link them back after we split them
+
+     - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/os/resourcesdir.zig#L11-L52
+     - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L745-L750
+     - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L818-L834
+
+     terminfo and shell integration should also be installable on remote machines
+
+     ```nix
+     { pkgs, ... }: {
+       environment.systemPackages = [ pkgs.ghostty.terminfo ];
+
+       programs.bash = {
+         interactiveShellInit = ''
+           if [[ "$TERM" == "xterm-ghostty" ]]; then
+             builtin source ${pkgs.ghostty.shell_integration}/bash/ghostty.bash
+           fi
+         '';
+       };
+     }
+     ```
+
+     On linux we can move the original files and make symlinks to them
+     but on darwin (when using the .app bundle) we need to copy the files
+     in order to maintain signed integrity
+  */
+  resourceDir = "${placeholder "out"}/Applications/Ghostty.app/Contents/Resources";
+  postFixup = ''
+    mkdir -p $terminfo/share
+    cp -r $resourceDir/terminfo $terminfo/share/terminfo
+
+    cp -r $resourceDir/ghostty/shell-integration $shell_integration
+
+    cp -r $resourceDir/vim/vimfiles $vim
+  '';
+
+  # Usually the multiple-outputs hook would take care of this, but
+  # our manpages are in the .app bundle
+  preFixup = ''
+    mkdir -p $man/share
+    cp -r $resourceDir/man $man/share/man
+  '';
+
+  meta = {
+    maintainers = with lib.maintainers; [ Enzime ];
+    outputsToInstall = [
+      "out"
+      "man"
+      "shell_integration"
+      "terminfo"
+    ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 3c7ad6786dde..47a5c9433968 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -1,190 +1,48 @@
 {
   lib,
   stdenv,
-  blueprint-compiler,
-  bzip2,
   callPackage,
-  fetchFromGitHub,
-  fontconfig,
-  freetype,
-  glib,
-  glslang,
-  gtk4-layer-shell,
-  harfbuzz,
-  libGL,
-  libX11,
-  libadwaita,
-  ncurses,
-  nixosTests,
-  oniguruma,
-  pandoc,
-  pkg-config,
-  removeReferencesTo,
-  versionCheckHook,
-  wrapGAppsHook4,
-  zig_0_14,
-
-  # Usually you would override `zig.hook` with this, but we do that internally
-  # since upstream recommends a non-default level
-  # https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/PACKAGING.md#build-options
-  optimizeLevel ? "ReleaseFast",
 }:
-let
-  zig = zig_0_14;
 
-  zig_hook = zig.hook.overrideAttrs {
-    zig_default_flags = "-Dcpu=baseline -Doptimize=${optimizeLevel} --color off";
-  };
+let
+  expression = if stdenv.hostPlatform.isDarwin then ./dmg.nix else ./source.nix;
+  package = callPackage expression { };
 in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ghostty";
-  version = "1.2.3";
-
-  outputs = [
-    "out"
-    "man"
-    "shell_integration"
-    "terminfo"
-    "vim"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "ghostty-org";
-    repo = "ghostty";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-0tmLOJCrrEnVc/ZCp/e646DTddXjv249QcSwkaukL30=";
-  };
-
-  deps = callPackage ./deps.nix {
-    name = "${finalAttrs.pname}-cache-${finalAttrs.version}";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    ncurses
-    pandoc
-    pkg-config
-    removeReferencesTo
-    zig_hook
-
-    # GTK frontend
-    glib # Required for `glib-compile-schemas`
-    wrapGAppsHook4
-    blueprint-compiler
-  ];
-
-  buildInputs = [
-    oniguruma
-
-    # GTK frontend
-    libadwaita
-    libX11
-    gtk4-layer-shell
-
-    # OpenGL renderer
-    glslang
-    libGL
-
-    # Font backend
-    bzip2
-    fontconfig
-    freetype
-    harfbuzz
-  ];
-
-  zigBuildFlags = [
-    "--system"
-    "${finalAttrs.deps}"
-    "-Dversion-string=${finalAttrs.version}"
-  ]
-  ++ lib.mapAttrsToList (name: package: "-fsys=${name} --search-prefix ${lib.getLib package}") {
-    inherit glslang;
-  };
-
-  zigCheckFlags = finalAttrs.zigBuildFlags;
-
-  doCheck = true;
 
-  /**
-    Ghostty really likes all of it's resources to be in the same directory, so link them back after we split them
-
-    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/os/resourcesdir.zig#L11-L52
-    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L745-L750
-    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L818-L834
-
-    terminfo and shell integration should also be installable on remote machines
-
-    ```nix
-    { pkgs, ... }: {
-      environment.systemPackages = [ pkgs.ghostty.terminfo ];
-
-      programs.bash = {
-        interactiveShellInit = ''
-          if [[ "$TERM" == "xterm-ghostty" ]]; then
-            builtin source ${pkgs.ghostty.shell_integration}/bash/ghostty.bash
-          fi
-        '';
-      };
-    }
-    ```
-  */
-  postFixup = ''
-    ln -s $man/share/man $out/share/man
-
-    moveToOutput share/terminfo $terminfo
-    ln -s $terminfo/share/terminfo $out/share/terminfo
-
-    mv $out/share/ghostty/shell-integration $shell_integration
-    ln -s $shell_integration $out/share/ghostty/shell-integration
-
-    mv $out/share/vim/vimfiles $vim
-    rmdir $out/share/vim
-    ln -s $vim $out/share/vim-plugins
-
-
-    remove-references-to -t ${finalAttrs.deps} $out/bin/.ghostty-wrapped
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  doInstallCheck = true;
-
-  versionCheckProgramArg = "--version";
-
-  passthru = {
-    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      inherit (nixosTests) allTerminfo;
-      nixos = nixosTests.terminal-emulators.ghostty;
-    };
-    updateScript = ./update.nu;
-  };
-
-  meta = {
-    description = "Fast, native, feature-rich terminal emulator pushing modern features";
-    longDescription = ''
-      Ghostty is a terminal emulator that differentiates itself by being
-      fast, feature-rich, and native. While there are many excellent terminal
-      emulators available, they all force you to choose between speed,
-      features, or native UIs. Ghostty provides all three.
-    '';
-    homepage = "https://ghostty.org/";
-    downloadPage = "https://ghostty.org/download";
-    changelog = "https://ghostty.org/docs/install/release-notes/${
-      builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
-    }";
-    license = lib.licenses.mit;
-    mainProgram = "ghostty";
-    maintainers = with lib.maintainers; [
-      jcollie
-      pluiedev
-      getchoo
-    ];
-    outputsToInstall = [
+package.overrideAttrs (
+  finalAttrs: oldAttrs: {
+    # Enforce these for a consistent API across different expressions
+    outputs = [
       "out"
+      "man"
+      "shell_integration"
+      "terminfo"
+      "vim"
     ];
-    platforms = lib.platforms.linux;
-  };
-})
+
+    # Point `nix edit`, etc. to the file that defines the attribute, not this
+    # entry point
+    pos = oldAttrs.pos or builtins.unsafeGetAttrPos "pname" finalAttrs;
+
+    passthru = lib.recursiveUpdate {
+      updateScript = ./update.nu;
+    } oldAttrs.passthru or { };
+
+    meta = lib.recursiveUpdate {
+      description = "Fast, native, feature-rich terminal emulator pushing modern features";
+      longDescription = ''
+        Ghostty is a terminal emulator that differentiates itself by being
+        fast, feature-rich, and native. While there are many excellent terminal
+        emulators available, they all force you to choose between speed,
+        features, or native UIs. Ghostty provides all three.
+      '';
+      homepage = "https://ghostty.org/";
+      downloadPage = "https://ghostty.org/download";
+      changelog = "https://ghostty.org/docs/install/release-notes/${
+        builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+      }";
+      license = lib.licenses.mit;
+      mainProgram = "ghostty";
+    } oldAttrs.meta or { };
+  }
+)
diff --git a/pkgs/by-name/gh/ghostty/source.nix b/pkgs/by-name/gh/ghostty/source.nix
new file mode 100644
index 000000000000..af987a66ca91
--- /dev/null
+++ b/pkgs/by-name/gh/ghostty/source.nix
@@ -0,0 +1,168 @@
+{
+  lib,
+  stdenv,
+  blueprint-compiler,
+  bzip2,
+  callPackage,
+  fetchFromGitHub,
+  fontconfig,
+  freetype,
+  glib,
+  glslang,
+  gtk4-layer-shell,
+  harfbuzz,
+  libGL,
+  libX11,
+  libadwaita,
+  ncurses,
+  nixosTests,
+  oniguruma,
+  pandoc,
+  pkg-config,
+  removeReferencesTo,
+  versionCheckHook,
+  wrapGAppsHook4,
+  zig_0_14,
+
+  # Usually you would override `zig.hook` with this, but we do that internally
+  # since upstream recommends a non-default level
+  # https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/PACKAGING.md#build-options
+  optimizeLevel ? "ReleaseFast",
+}:
+let
+  zig = zig_0_14;
+
+  zig_hook = zig.hook.overrideAttrs {
+    zig_default_flags = "-Dcpu=baseline -Doptimize=${optimizeLevel} --color off";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ghostty";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "ghostty-org";
+    repo = "ghostty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0tmLOJCrrEnVc/ZCp/e646DTddXjv249QcSwkaukL30=";
+  };
+
+  deps = callPackage ./deps.nix {
+    name = "${finalAttrs.pname}-cache-${finalAttrs.version}";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    ncurses
+    pandoc
+    pkg-config
+    removeReferencesTo
+    zig_hook
+
+    # GTK frontend
+    glib # Required for `glib-compile-schemas`
+    wrapGAppsHook4
+    blueprint-compiler
+  ];
+
+  buildInputs = [
+    oniguruma
+
+    # GTK frontend
+    libadwaita
+    libX11
+    gtk4-layer-shell
+
+    # OpenGL renderer
+    glslang
+    libGL
+
+    # Font backend
+    bzip2
+    fontconfig
+    freetype
+    harfbuzz
+  ];
+
+  zigBuildFlags = [
+    "--system"
+    "${finalAttrs.deps}"
+    "-Dversion-string=${finalAttrs.version}"
+  ]
+  ++ lib.mapAttrsToList (name: package: "-fsys=${name} --search-prefix ${lib.getLib package}") {
+    inherit glslang;
+  };
+
+  zigCheckFlags = finalAttrs.zigBuildFlags;
+
+  doCheck = true;
+
+  /**
+    Ghostty really likes all of it's resources to be in the same directory, so link them back after we split them
+
+    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/os/resourcesdir.zig#L11-L52
+    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L745-L750
+    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L818-L834
+
+    terminfo and shell integration should also be installable on remote machines
+
+    ```nix
+    { pkgs, ... }: {
+      environment.systemPackages = [ pkgs.ghostty.terminfo ];
+
+      programs.bash = {
+        interactiveShellInit = ''
+          if [[ "$TERM" == "xterm-ghostty" ]]; then
+            builtin source ${pkgs.ghostty.shell_integration}/bash/ghostty.bash
+          fi
+        '';
+      };
+    }
+    ```
+  */
+  postFixup = ''
+    ln -s $man/share/man $out/share/man
+
+    moveToOutput share/terminfo $terminfo
+    ln -s $terminfo/share/terminfo $out/share/terminfo
+
+    mv $out/share/ghostty/shell-integration $shell_integration
+    ln -s $shell_integration $out/share/ghostty/shell-integration
+
+    mv $out/share/vim/vimfiles $vim
+    rmdir $out/share/vim
+    ln -s $vim $out/share/vim-plugins
+
+
+    remove-references-to -t ${finalAttrs.deps} $out/bin/.ghostty-wrapped
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      inherit (nixosTests) allTerminfo;
+      nixos = nixosTests.terminal-emulators.ghostty;
+    };
+    updateScript = ./update.nu;
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      jcollie
+      pluiedev
+      getchoo
+    ];
+    outputsToInstall = [
+      "out"
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/gh/ghostty/update.nu b/pkgs/by-name/gh/ghostty/update.nu
index 9005e8f51f6e..a1a8adfd410e 100755
--- a/pkgs/by-name/gh/ghostty/update.nu
+++ b/pkgs/by-name/gh/ghostty/update.nu
@@ -16,7 +16,7 @@ if $latest == $current {
 
 print $"Updating Ghostty: ($current) -> ($latest)"
 
-^update-source-version ghostty $latest --file=./pkgs/by-name/gh/ghostty/package.nix
+^update-source-version ghostty $latest --file=./pkgs/by-name/gh/ghostty/source.nix
 
 # Update deps.nix
 http get $"https://raw.githubusercontent.com/ghostty-org/ghostty/refs/tags/v($latest)/build.zig.zon.nix"
@@ -27,8 +27,8 @@ http get $"https://raw.githubusercontent.com/ghostty-org/ghostty/refs/tags/v($la
 # and so it's possible for a Git tag to have no corresponding notarized DMG download.
 # Don't fail here if that happens.
 try {
-  ^update-source-version ghostty-bin $latest --file=./pkgs/by-name/gh/ghostty-bin/package.nix
+  ^update-source-version ghostty $latest --file=./pkgs/by-name/gh/ghostty/dmg.nix
 } catch {
-  print "Failed to update bin package (is the DMG file uploaded yet?)"
+  print "Failed to update DMG package (is the DMG file uploaded yet?)"
 }
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dc6dc101c845..2cc43f2b7b4b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1048,6 +1048,7 @@ mapAliases {
   gfortran12 = throw "gfortran12 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gg = go-graft; # Added 2025-03-07
   ggobi = throw "'ggobi' has been removed from Nixpkgs, as it is unmaintained and broken"; # Added 2025-05-18
+  ghostty-bin = lib.warnOnInstantiate "'ghostty-bin' has been merged with and renamed to 'ghostty'" ghostty; # Added 2025-10-24
   ghostwriter = makePlasma5Throw "ghostwriter"; # Added 2023-03-18
   gimp3 = gimp; # added 2025-10-03
   gimp3-with-plugins = gimp-with-plugins; # added 2025-10-03
