From: "georgkrause" <georgkrause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tine: init at 0.6.2
Date: Tue, 13 Oct 2026 09:02:06 +0000
Message-ID: <544077.c6142080096@nixpkgs.nixlore.dev>
In-Reply-To: <544077@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077#issuecomment-6142080096
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current state:

```nix
{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,
  fetchNpmDeps,
  cargo-tauri,
  nodejs,
  npmHooks,
  pkg-config,
  libX11,
  dbus,
  glib,
  gtk3,
  libsoup_3,
  webkitgtk_4_1,
  wrapGAppsHook3,
  gst_all_1
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "tine";
  version = "0.7.1";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "martinkoutecky";
    repo = "tine";
    tag = "v${finalAttrs.version}";
    hash = "sha256-RuvIAlI0dwmXEy8qPrABYCb6a0g8MOd5Ws/wa9l9wkg=";
  };

  cargoHash = "sha256-OmvywTwnpNZ7ALWlLmU+QEQAvYM+N55fNFvzvvqCLzM=";

  npmDeps = fetchNpmDeps {
    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
    inherit (finalAttrs) src;
    hash = "sha256-C+3Gl78P3OONK0OzaCncdrUN2H7UfhSSNIhnKoLxwxM=";
  };

  nativeBuildInputs = [
    cargo-tauri.hook
    nodejs
    npmHooks.npmConfigHook
    pkg-config
    wrapGAppsHook3
  ];

  buildInputs = with gst_all_1; [
    libX11
    dbus
    glib
    gtk3
    libsoup_3
    webkitgtk_4_1
    gstreamer
    gst-plugins-base
    gst-plugins-good
  ];

  buildAndTestSubdir = "src-tauri";

  tauriBuildFlags = [ "--no-bundle" "--features" "custom-protocol"];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/tine $out/bin/

    runHook postInstall
  '';

  meta = {
    description = "Fast, local, Logseq-compatible outliner";
    homepage = "https://github.com/martinkoutecky/tine";
    license = lib.licenses.agpl3Only;
    mainProgram = "tine";
    maintainers = with lib.maintainers; [ fcosanabria georgkrause ];
    platforms = lib.platforms.linux;
  };
})
```

Edit1: Use `wrapGAppsHook3` instead of `wrapGAppsHook4` (newer is not better here, it needs to fit the gtk version)
Edit2: Add `"--features" "custom-protocol"` to `tauriBuildFlags`, which is now required to run the app
Edit3: I took the freedom to add myself to the maintainers
