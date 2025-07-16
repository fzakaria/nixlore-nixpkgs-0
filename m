From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plausible: move to by-name
Date: Wed, 16 Jul 2025 11:34:22 +0000
Message-ID: <425757.patch.bf3eddaa7296@nixpkgs.nixlore.dev>
In-Reply-To: <425757@nixpkgs.nixlore.dev>
References: <425757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425757/commits/bf3eddaa729694d36085b7ebc537fbada4ce94c7
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plausible/package.nix       | 186 ++++++++++++++++++++
 pkgs/servers/web-apps/plausible/default.nix | 186 --------------------
 pkgs/top-level/all-packages.nix             |   2 +-
 3 files changed, 187 insertions(+), 187 deletions(-)
 create mode 100644 pkgs/by-name/pl/plausible/package.nix
 delete mode 100644 pkgs/servers/web-apps/plausible/default.nix

diff --git a/pkgs/by-name/pl/plausible/package.nix b/pkgs/by-name/pl/plausible/package.nix
new file mode 100644
index 000000000000..3b4a01bfabc3
--- /dev/null
+++ b/pkgs/by-name/pl/plausible/package.nix
@@ -0,0 +1,186 @@
+{
+  lib,
+  beamPackages,
+  buildNpmPackage,
+  rustPlatform,
+  fetchFromGitHub,
+  nodejs,
+  runCommand,
+  nixosTests,
+  npm-lockfile-fix,
+  nix-update-script,
+  brotli,
+  tailwindcss_3,
+  esbuild,
+  ...
+}:
+
+let
+  pname = "plausible";
+  version = "2.1.5";
+  mixEnv = "ce";
+
+  src = fetchFromGitHub {
+    owner = "plausible";
+    repo = "analytics";
+    rev = "v${version}";
+    hash = "sha256-4gwK/AxzhsU0vgvKgIXrOyQLCgZMeZyKjj7PWbUmJ+8=";
+    postFetch = ''
+      ${lib.getExe npm-lockfile-fix} $out/assets/package-lock.json
+      sed -ie '
+        /defp deps do/ {
+          n
+          /\[/ a\
+            \{:rustler, ">= 0.0.0", optional: true \},
+          }
+      ' $out/mix.exs
+      cat >> $out/config/config.exs <<EOF
+      config :mjml, Mjml.Native,
+        crate: :mjml_nif,
+        skip_compilation?: true
+      EOF
+    '';
+  };
+
+  assets = buildNpmPackage {
+    pname = "${pname}-assets";
+    inherit version;
+    src = "${src}/assets";
+    npmDepsHash = "sha256-Rf1+G9F/CMK09KEh022vHe02FADJtARKX4QEVbmvSqk=";
+    dontNpmBuild = true;
+    installPhase = ''
+      runHook preInstall
+      cp -r . "$out"
+      runHook postInstall
+    '';
+  };
+
+  tracker = buildNpmPackage {
+    pname = "${pname}-tracker";
+    inherit version;
+    src = "${src}/tracker";
+    npmDepsHash = "sha256-ng0YpBZc0vcg5Bsr1LmgXtzNCtNV6hJIgLt3m3yRdh4=";
+    dontNpmBuild = true;
+    installPhase = ''
+      runHook preInstall
+      cp -r . "$out"
+      runHook postInstall
+    '';
+  };
+
+  mixFodDeps = beamPackages.fetchMixDeps {
+    inherit
+      pname
+      version
+      src
+      mixEnv
+      ;
+    hash = "sha256-edQ8byeV0WUaYDYMnmrstC6L2jztidR/JikGZLpX3WE=";
+  };
+
+  mjmlNif = rustPlatform.buildRustPackage {
+    pname = "mjml-native";
+    version = "";
+    src = "${mixFodDeps}/mjml/native/mjml_nif";
+
+    cargoHash = "sha256-zDWOik65PWAMpIDDcG+DibprPVW/k+Q83+fjFI5vWaY=";
+    doCheck = false;
+
+    env = {
+      RUSTLER_PRECOMPILED_FORCE_BUILD_ALL = "true";
+      RUSTLER_PRECOMPILED_GLOBAL_CACHE_PATH = "unused-but-required";
+    };
+  };
+
+  patchedMixFodDeps =
+    runCommand mixFodDeps.name
+      {
+        inherit (mixFodDeps) hash;
+      }
+      ''
+        mkdir $out
+        cp -r --no-preserve=mode ${mixFodDeps}/. $out
+
+        mkdir -p $out/mjml/priv/native
+        for lib in ${mjmlNif}/lib/*
+        do
+          # normalies suffix to .so, otherswise build would fail on darwin
+          file=''${lib##*/}
+          base=''${file%.*}
+          ln -s "$lib" $out/mjml/priv/native/$base.so
+        done
+      '';
+
+in
+beamPackages.mixRelease rec {
+  inherit
+    pname
+    version
+    src
+    mixEnv
+    ;
+
+  nativeBuildInputs = [
+    nodejs
+    brotli
+  ];
+
+  mixFodDeps = patchedMixFodDeps;
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) plausible;
+    };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "-s"
+        "tracker"
+        "-s"
+        "assets"
+        "-s"
+        "mjmlNif"
+      ];
+    };
+    inherit
+      assets
+      tracker
+      mjmlNif
+      ;
+  };
+
+  env = {
+    APP_VERSION = version;
+    RUSTLER_PRECOMPILED_FORCE_BUILD_ALL = "true";
+    RUSTLER_PRECOMPILED_GLOBAL_CACHE_PATH = "unused-but-required";
+  };
+
+  preBuild = ''
+    rm -r assets tracker
+    cp --no-preserve=mode -r ${assets} assets
+    cp -r ${tracker} tracker
+
+    cat >> config/config.exs <<EOF
+    config :tailwind, path: "${lib.getExe tailwindcss_3}"
+    config :esbuild, path: "${lib.getExe esbuild}"
+    EOF
+  '';
+
+  postBuild = ''
+    npm run deploy --prefix ./tracker
+
+    # for external task you need a workaround for the no deps check flag
+    # https://github.com/phoenixframework/phoenix/issues/2690
+    mix do deps.loadpaths --no-deps-check, assets.deploy
+    mix do deps.loadpaths --no-deps-check, phx.digest priv/static
+  '';
+
+  meta = with lib; {
+    license = licenses.agpl3Plus;
+    homepage = "https://plausible.io/";
+    changelog = "https://github.com/plausible/analytics/blob/${src.rev}/CHANGELOG.md";
+    description = "Simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics";
+    mainProgram = "plausible";
+    teams = [ teams.cyberus ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
deleted file mode 100644
index 3b4a01bfabc3..000000000000
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ /dev/null
@@ -1,186 +0,0 @@
-{
-  lib,
-  beamPackages,
-  buildNpmPackage,
-  rustPlatform,
-  fetchFromGitHub,
-  nodejs,
-  runCommand,
-  nixosTests,
-  npm-lockfile-fix,
-  nix-update-script,
-  brotli,
-  tailwindcss_3,
-  esbuild,
-  ...
-}:
-
-let
-  pname = "plausible";
-  version = "2.1.5";
-  mixEnv = "ce";
-
-  src = fetchFromGitHub {
-    owner = "plausible";
-    repo = "analytics";
-    rev = "v${version}";
-    hash = "sha256-4gwK/AxzhsU0vgvKgIXrOyQLCgZMeZyKjj7PWbUmJ+8=";
-    postFetch = ''
-      ${lib.getExe npm-lockfile-fix} $out/assets/package-lock.json
-      sed -ie '
-        /defp deps do/ {
-          n
-          /\[/ a\
-            \{:rustler, ">= 0.0.0", optional: true \},
-          }
-      ' $out/mix.exs
-      cat >> $out/config/config.exs <<EOF
-      config :mjml, Mjml.Native,
-        crate: :mjml_nif,
-        skip_compilation?: true
-      EOF
-    '';
-  };
-
-  assets = buildNpmPackage {
-    pname = "${pname}-assets";
-    inherit version;
-    src = "${src}/assets";
-    npmDepsHash = "sha256-Rf1+G9F/CMK09KEh022vHe02FADJtARKX4QEVbmvSqk=";
-    dontNpmBuild = true;
-    installPhase = ''
-      runHook preInstall
-      cp -r . "$out"
-      runHook postInstall
-    '';
-  };
-
-  tracker = buildNpmPackage {
-    pname = "${pname}-tracker";
-    inherit version;
-    src = "${src}/tracker";
-    npmDepsHash = "sha256-ng0YpBZc0vcg5Bsr1LmgXtzNCtNV6hJIgLt3m3yRdh4=";
-    dontNpmBuild = true;
-    installPhase = ''
-      runHook preInstall
-      cp -r . "$out"
-      runHook postInstall
-    '';
-  };
-
-  mixFodDeps = beamPackages.fetchMixDeps {
-    inherit
-      pname
-      version
-      src
-      mixEnv
-      ;
-    hash = "sha256-edQ8byeV0WUaYDYMnmrstC6L2jztidR/JikGZLpX3WE=";
-  };
-
-  mjmlNif = rustPlatform.buildRustPackage {
-    pname = "mjml-native";
-    version = "";
-    src = "${mixFodDeps}/mjml/native/mjml_nif";
-
-    cargoHash = "sha256-zDWOik65PWAMpIDDcG+DibprPVW/k+Q83+fjFI5vWaY=";
-    doCheck = false;
-
-    env = {
-      RUSTLER_PRECOMPILED_FORCE_BUILD_ALL = "true";
-      RUSTLER_PRECOMPILED_GLOBAL_CACHE_PATH = "unused-but-required";
-    };
-  };
-
-  patchedMixFodDeps =
-    runCommand mixFodDeps.name
-      {
-        inherit (mixFodDeps) hash;
-      }
-      ''
-        mkdir $out
-        cp -r --no-preserve=mode ${mixFodDeps}/. $out
-
-        mkdir -p $out/mjml/priv/native
-        for lib in ${mjmlNif}/lib/*
-        do
-          # normalies suffix to .so, otherswise build would fail on darwin
-          file=''${lib##*/}
-          base=''${file%.*}
-          ln -s "$lib" $out/mjml/priv/native/$base.so
-        done
-      '';
-
-in
-beamPackages.mixRelease rec {
-  inherit
-    pname
-    version
-    src
-    mixEnv
-    ;
-
-  nativeBuildInputs = [
-    nodejs
-    brotli
-  ];
-
-  mixFodDeps = patchedMixFodDeps;
-
-  passthru = {
-    tests = {
-      inherit (nixosTests) plausible;
-    };
-    updateScript = nix-update-script {
-      extraArgs = [
-        "-s"
-        "tracker"
-        "-s"
-        "assets"
-        "-s"
-        "mjmlNif"
-      ];
-    };
-    inherit
-      assets
-      tracker
-      mjmlNif
-      ;
-  };
-
-  env = {
-    APP_VERSION = version;
-    RUSTLER_PRECOMPILED_FORCE_BUILD_ALL = "true";
-    RUSTLER_PRECOMPILED_GLOBAL_CACHE_PATH = "unused-but-required";
-  };
-
-  preBuild = ''
-    rm -r assets tracker
-    cp --no-preserve=mode -r ${assets} assets
-    cp -r ${tracker} tracker
-
-    cat >> config/config.exs <<EOF
-    config :tailwind, path: "${lib.getExe tailwindcss_3}"
-    config :esbuild, path: "${lib.getExe esbuild}"
-    EOF
-  '';
-
-  postBuild = ''
-    npm run deploy --prefix ./tracker
-
-    # for external task you need a workaround for the no deps check flag
-    # https://github.com/phoenixframework/phoenix/issues/2690
-    mix do deps.loadpaths --no-deps-check, assets.deploy
-    mix do deps.loadpaths --no-deps-check, phx.digest priv/static
-  '';
-
-  meta = with lib; {
-    license = licenses.agpl3Plus;
-    homepage = "https://plausible.io/";
-    changelog = "https://github.com/plausible/analytics/blob/${src.rev}/CHANGELOG.md";
-    description = "Simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics";
-    mainProgram = "plausible";
-    teams = [ teams.cyberus ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ac586e25d62..2508a0cd8ee3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1760,7 +1760,7 @@ with pkgs;
 
   lukesmithxyz-bible-kjv = callPackage ../applications/misc/kjv/lukesmithxyz-kjv.nix { };
 
-  plausible = callPackage ../servers/web-apps/plausible {
+  plausible = callPackage ../by-name/pl/plausible/package.nix {
     elixir = elixir_1_17;
     beamPackages = beamPackages.extend (self: super: { elixir = elixir_1_17; });
   };
