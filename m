From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librecalculator-bin: init at 0.1.0
Date: Tue, 08 Dec 2026 22:27:46 +0000
Message-ID: <581930.c7533263567@nixpkgs.nixlore.dev>
In-Reply-To: <581930@nixpkgs.nixlore.dev>
References: <581930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581930#issuecomment-7533263567
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can also be built from source:
```
{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,
  bun,
  nodejs,
  cargo-tauri,
  pkg-config,
  wrapGAppsHook4,
  glib-networking,
  libayatana-appindicator,
  webkitgtk_4_1,
  writableTmpDirAsHomeHook,
  zstd,
  nix-update-script,
}:

let
  # Bun has no dedicated fetcher in nixpkgs yet; this mirrors the helper used by
  # pkgs/by-name/op/opencode. It downloads the whole Bun package cache so the
  # actual build can run `bun install --offline`.
  fetchBunDeps =
    {
      pname,
      src,
      version,
      hash ? lib.fakeHash,
    }:
    stdenv.mkDerivation {
      pname = "${pname}-bun-deps";
      inherit version src;

      __structuredAttrs = true;
      strictDeps = true;

      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
        "GIT_PROXY_COMMAND"
        "SOCKS_SERVER"
      ];

      nativeBuildInputs = [
        bun
        writableTmpDirAsHomeHook
        zstd
      ];

      dontConfigure = true;

      buildPhase = ''
        runHook preBuild

        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)/bun-cache
        bun pm fetch --os='*' --cpu='*' --libc='*'
        find "$BUN_INSTALL_CACHE_DIR" -mindepth 2 -maxdepth 3 -type l -delete
        find "$BUN_INSTALL_CACHE_DIR" -mindepth 1 -maxdepth 2 -type d -empty -delete

        mkdir -p $out
        LC_ALL=C tar \
          --sort=name \
          --mtime="@$SOURCE_DATE_EPOCH" \
          --owner=0 --group=0 --numeric-owner \
          --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
          --zstd -cf $out/bun-cache.tar.zst \
          -C "$BUN_INSTALL_CACHE_DIR" .

        runHook postBuild
      '';

      outputHash = hash;
      outputHashMode = "recursive";
    };
in
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "librecalculator";
  version = "0.1.0";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "tonyzedginidze";
    repo = "librecalculator";
    tag = "v${finalAttrs.version}";
    hash = "sha256-1qZC1yme5JtZNOMze3rwMq07Z4THa1+9EXH4qQ0VcQc=";
  };

  bunDeps = fetchBunDeps {
    inherit (finalAttrs) pname version src;
    hash = "sha256-pzhoHq3KpMqUCq2UMW3Bkhxxx+kq4S/qA5MxSrGy5eA=";
  };

  cargoRoot = "apps/desktop/src-tauri";
  buildAndTestSubdir = finalAttrs.cargoRoot;

  cargoHash = "sha256-aDGkK4SMEiqyUvVZuPE1Qs6Plc3o3hMp20JrMHxD9j8=";

  postPatch = ''
    export BUN_INSTALL_CACHE_DIR="$(mktemp -d)"
    tar --zstd --no-same-owner \
      -xf "$bunDeps/bun-cache.tar.zst" \
      -C "$BUN_INSTALL_CACHE_DIR"

    bun install --frozen-lockfile --offline --ignore-scripts

    patchShebangs node_modules
    for dir in apps/*/node_modules packages/*/node_modules; do
      if [ -d "$dir" ]; then
        patchShebangs "$dir"
      fi
    done

    # libappindicator-sys loads the library via dlopen() using this soname.
    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
      --replace-fail "libayatana-appindicator3.so.1" \
      "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
  '';

  nativeBuildInputs = [
    cargo-tauri.hook
    bun
    nodejs
    pkg-config
    writableTmpDirAsHomeHook
    zstd
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    wrapGAppsHook4
  ];

  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    glib-networking
    libayatana-appindicator
    webkitgtk_4_1
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Collection of calculators that show their working";
    longDescription = ''
      Libre Calculator is a free collection of calculators. Every result comes
      with a worked explanation of how it was reached, and a quick panel opens
      from anywhere with a keyboard shortcut.
    '';
    homepage = "https://github.com/tonyzedginidze/librecalculator";
    changelog = "https://github.com/tonyzedginidze/librecalculator/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    mainProgram = "libre-calculator-desktop";
    platforms = lib.platforms.linux;
    sourceProvenance = with lib.sourceTypes; [ fromSource ];
  };
})
```
(derived using DeepSeek: V4.1-Flash (1017))
