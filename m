From: "green-lad" <green-lad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tine: init at 0.6.2
Date: Mon, 14 Sep 2026 16:41:15 +0000
Message-ID: <544077.c5667410862@nixpkgs.nixlore.dev>
In-Reply-To: <544077@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077#issuecomment-5667410862
X-GitHub-Login: green-lad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildInputs` are missing. I updated to the current latest version 0.6.982. The following builds and as far as I can tell everything works, except for embedded video links, which don't seem to work with the AppImage either:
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
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "tine";
  version = "0.6.982";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "martinkoutecky";
    repo = "tine";
    tag = "v${finalAttrs.version}";
    hash = "sha256-PdYmzac1i9xASa3fJlxadlgOFczjj4EPKFdHp8U45xc=";
  };

  cargoHash = "sha256-UjPk9szOnEU/KdNpL60SzVdREAoRn/KbAyh8R0Q0lzk=";

  npmDeps = fetchNpmDeps {
    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
    inherit (finalAttrs) src;
    hash = "sha256-fPwCBFmNYfCKjKn264HuURRtLMKeSF4Pv36t/JEmfDA=";
  };

  nativeBuildInputs = [
    cargo-tauri.hook
    nodejs
    npmHooks.npmConfigHook
    pkg-config
  ];

  buildInputs = [
    libX11
    dbus
    glib
    gtk3
    libsoup_3
    webkitgtk_4_1
  ];

  buildAndTestSubdir = "src-tauri";

  tauriBuildFlags = [ "--no-bundle" ];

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
    maintainers = with lib.maintainers; [ fcosanabria ];
    platforms = lib.platforms.linux;
  };
})
```
