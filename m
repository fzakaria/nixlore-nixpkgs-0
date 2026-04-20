From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] niimblue: init at 0-unstable-2026-05-04
Date: Mon, 20 Apr 2026 21:29:42 +0000
Message-ID: <511882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511882
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

I tried to build and use the tauri distribution of this application like this, but webkitgtk does not support webusb, webserial or bluetooth, which is required for this application. So I figure just building this npm package will for now allow us to make a module, or allow users to make modules based on their preference, at least we can call it and use it this way.
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  buildNpmPackage,
  cargo-tauri,
  wrapGAppsHook3,
  nix-update-script,
  openssl,
  pkg-config,
  rustPlatform,
  webkitgtk_4_1,
}:
let
  version = "0-unstable-2026-04-13";
  src = fetchFromGitHub {
    owner = "MultiMote";
    repo = "niimblue";
    rev = "f2018dfa8c4f3190ce2c312a93fc85933624b44a";
    hash = "sha256-M7/mfsaRNTzEWpNFsJuBVSwnWlcBjwXxB2nrZbv7uRI=";
  };

  frontend = buildNpmPackage (finalAttrs: {
    pname = "niimblue";
    inherit version;
    src = fetchFromGitHub {
      owner = "MultiMote";
      repo = "niimblue";
      rev = "f2018dfa8c4f3190ce2c312a93fc85933624b44a";
      hash = "sha256-M7/mfsaRNTzEWpNFsJuBVSwnWlcBjwXxB2nrZbv7uRI=";
    };
    preInstall = ''
      mkdir -p $out
      cp -r dist/ $out/dist
    '';
    postPatch = ''
      cp ${./package-lock.json} package-lock.json
    '';
    npmDepsHash = "sha256-6Rw6wbA6UEGboh6NYH73HyKGSv/mIyRkZoVkHjzgjm4=";
    meta = {
      description = "NIIMBOT custom web client/app. Design and print labels with NIIMBOT printers directly from your PC or mobile web browser";
      homepage = "https://github.com/MultiMote/niimblue";
      license = lib.licenses.mit;
      maintainers = with lib.maintainers; [ matthewcroughan ];
      mainProgram = "niimblue";
      platforms = lib.platforms.all;
    };
  });
in
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "niimblue";
  inherit version src;


  sourceRoot = "${src.name}/standalone-apps/tauri-windows";
  cargoHash = "sha256-m6FQqUuXWATj1xAEMsyWIM/nngqGFChesSZ5464fPgE=";

  postPatch = ''
    cp -r --no-preserve=mode ${frontend}/dist ./www
    cp ${frontend}/lib/node_modules/niimblue/public/favicon-512.png  src-tauri/icons/icon.png

  '';

  nativeBuildInputs = [
    cargo-tauri.hook
    pkg-config
  ];

  buildInputs = [
    openssl
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    wrapGAppsHook3
    (webkitgtk_4_1.override { enableExperimental = true; })
  ];

  cargoRoot = "src-tauri";
  buildAndTestSubdir = "src-tauri";

  passthru = {
    updateScript = nix-update-script {
      extraArgs = [
        "-s"
        "frontend"
      ];
    };
    inherit frontend;
  };
})
```
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511882
base-commit: f8fd68fdfe64386c0b1c733ea4494cbf1621d428
