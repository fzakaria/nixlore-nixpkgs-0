From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin-desktop: drop
Date: Sat, 24 Oct 2026 07:07:27 +0000
Message-ID: <578188.patch.bdb041f482a4@nixpkgs.nixlore.dev>
In-Reply-To: <578188@nixpkgs.nixlore.dev>
References: <578188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578188/commits/bdb041f482a4225f2a5f4646a4ca5f2b2b7d2d83
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin-desktop/package.nix | 173 ----------------------
 pkgs/top-level/aliases.nix                |   1 +
 2 files changed, 1 insertion(+), 173 deletions(-)
 delete mode 100644 pkgs/by-name/at/atuin-desktop/package.nix

diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
deleted file mode 100644
index 20742726a04a..000000000000
--- a/pkgs/by-name/at/atuin-desktop/package.nix
+++ /dev/null
@@ -1,173 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  wrapGAppsHook4,
-  nix-update-script,
-
-  cargo-tauri,
-  nodejs,
-  pkg-config,
-  bun,
-  writableTmpDirAsHomeHook,
-
-  alsa-lib,
-  glib-networking,
-  libappindicator,
-  openssl,
-  webkitgtk_4_1,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "atuin-desktop";
-  version = "0.2.20";
-
-  src = fetchFromGitHub {
-    owner = "atuinsh";
-    repo = "desktop";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8FMB64UeGhXpWD5w33okpOVwKInrQ5R33aZuKIRCFEs=";
-  };
-
-  cargoRoot = "./.";
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-68yQkgIVpqUo5tOcvxKh6NOkW565V94zHIZeI4q7nNA=";
-  };
-
-  node_modules = stdenv.mkDerivation {
-    inherit (finalAttrs) src version;
-    pname = "${finalAttrs.pname}-node_modules";
-
-    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
-      "GIT_PROXY_COMMAND"
-      "SOCKS_SERVER"
-    ];
-
-    nativeBuildInputs = [
-      bun
-      writableTmpDirAsHomeHook
-    ];
-
-    dontConfigure = true;
-    dontFixup = true;
-    dontPatchShebangs = true; # Patch shebangs manually in configurePhase after copying node_modules in the main derivation.
-
-    buildPhase = ''
-      runHook preBuild
-
-      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
-
-      # Install dependencies without running lifecycle scripts:
-      #  - Skip scripts to avoid running ts-tiny-activerecord's prepare script with unpatched shebangs.
-      #  - Rebuild in the main derivation after shebangs are patched there manually.
-      bun install \
-        --force \
-        --no-progress \
-        --frozen-lockfile \
-        --ignore-scripts
-
-      runHook postBuild
-    '';
-    installPhase = ''
-      runHook preInstall
-
-      cp -R ./node_modules $out
-
-      runHook postInstall
-    '';
-    outputHash =
-      {
-        aarch64-darwin = "sha256-YbjDAa2KG8U0ODqIYc5h7iNr5px+6+iforDrPomOVDo=";
-        aarch64-linux = "sha256-JoUPAfBF4xdQxtx+J/VNpYomBACNsL7Wes0XXuGByGk=";
-        x86_64-linux = "sha256-w8fMS6f+F+23EtMjjl0RsHMm6b5jOXSwUDAc21vqLAg=";
-      }
-      .${stdenv.hostPlatform.system}
-        or (throw "${finalAttrs.pname}: Platform ${stdenv.hostPlatform.system} is not packaged yet.");
-    outputHashMode = "recursive";
-  };
-
-  nativeBuildInputs = [
-    cargo-tauri.hook
-    rustPlatform.bindgenHook
-    bun
-    nodejs
-    pkg-config
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    glib-networking
-    libappindicator
-    openssl
-    webkitgtk_4_1
-  ];
-
-  env = {
-    # Used upstream: https://github.com/atuinsh/desktop/blob/v0.2.19/.envrc#L1
-    NODE_OPTIONS = "--max-old-space-size=6144";
-
-    # TMP: Fix build failure with GCC 15.
-    NIX_CFLAGS_COMPILE = "-std=gnu17";
-  };
-
-  # Otherwise tauri will look for a private key we don't have.
-  tauriConf = builtins.toJSON { bundle.createUpdaterArtifacts = false; };
-  preBuild = ''
-    tauriConfPath="tauriConf"
-    printf "%s" "$tauriConf" > "$tauriConfPath"
-    tauriBuildFlags+=(
-      "--config"
-      "$tauriConfPath"
-    )
-  '';
-
-  configurePhase = ''
-    runHook preConfigure
-
-    cp -R ${finalAttrs.node_modules} node_modules/
-
-    # Bun takes executables from this folder.
-    chmod -R u+rw node_modules
-    chmod -R u+x node_modules/.bin
-
-    patchShebangs node_modules
-
-    # Run lifecycle scripts for ts-tiny-activerecord with patched shebangs:
-    #  - ts-tiny-activerecord has a `prepare` script that compiles TypeScript into JavaScript.
-    cd node_modules/ts-tiny-activerecord
-    npm run prepare
-    cd ../..
-
-    export HOME=$TMPDIR
-    export PATH="$PWD/node_modules/.bin:$PATH"
-
-    runHook postConfigure
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  checkFlags = [
-    "--skip=ui::viewport::tests::test_add_line_scrolling"
-    "--skip=ui::viewport::tests::test_line_wrapping"
-  ];
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Local-first, executable runbook editor";
-    homepage = "https://atuin.sh";
-    downloadPage = "https://github.com/atuinsh/desktop";
-    changelog = "https://github.com/atuinsh/desktop/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      adda
-      dzervas
-      randoneering
-    ];
-    mainProgram = "atuin-desktop";
-    platforms = with lib.platforms; windows ++ darwin ++ linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4383cc957067..5aea5e0ac590 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -367,6 +367,7 @@ mapAliases {
   astronomer = throw "'astronomer' has been removed, as it has been unmaintained upstream since August 2020"; # Added 2026-01-01
   atlassian-cli = appfire-cli; # Added 2025-09-29
   ats = throw "'ats' has been removed as it is unmaintained for 10 years and broken"; # Added 2025-05-17
+  atuin-desktop = throw "'atuin-desktop' has been removed because it has been archived upstream on 2026-09-30"; # Added 2026-10-24
   audacity_4 = audacity; # Added 2026-09-05
   audio-recorder = throw "'audio-recorder' has been removed, as it is unmaintained upstream and broken. Consider using 'gnome-sound-recorder' or 'reco' instead"; # Added 2026-01-02
   august = throw "'august' has been removed, as it has been unmaintained since august 2023"; # Added 2025-12-25
