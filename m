From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxyromon: init at 0.24.0
Date: Mon, 10 Aug 2026 21:45:33 +0000
Message-ID: <549918.r4901202387@nixpkgs.nixlore.dev>
In-Reply-To: <549918@nixpkgs.nixlore.dev>
References: <549918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549918#pullrequestreview-4901202387
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution! Please consider making these changes. I've modernized/restructured it a bit, bumped to the latest version, and added a version check.

Haven't fully tested it, but it builds and basic commands work. It can't find `nsz` on path for me since, I'm assuming, I haven't installed prod.keys, etc.

``` nix
{
  lib,
  fetchFromGitHub,
  bchunk,
  cdrkit,
  ctrtool,
  dolphin-emu,
  flips,
  makeWrapper,
  mame,
  maxcso,
  nsz,
  p7zip,
  pkg-config,
  rustPlatform,
  versionCheckHook,
  wiimms-iso-tools,
  xdelta,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "oxyromon";
  version = "0.22.0";

  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "alucryd";
    repo = "oxyromon";
    tag = finalAttrs.version;
    hash = "sha256-m5LxTsqfNdr6sgKxK1kLBOT7QGfFLc8GQUqATsL1a38=";
  };

  nativeBuildInputs = [
    makeWrapper
    pkg-config
  ];

  cargoHash = "sha256-MbaK2HuIep5Yp4pNRs5X7moSzdP/Kj7jZ/zakok9oIU=";

  # Requires internet access
  doCheck = false;

  postFixup =
    let
      runtimeDeps = [
        # disc images
        bchunk
        cdrkit
        p7zip
        # rom patching
        flips
        xdelta
        # console-specific tools
        ctrtool
        dolphin-emu
        mame.tools
        maxcso
        nsz
        wiimms-iso-tools
      ];
    in
    ''
      wrapProgram $out/bin/oxyromon \
        --prefix PATH : ${lib.makeBinPath runtimeDeps}
    '';

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

  meta = {
    description = "Rusty ROM organizer";
    longDescription = ''
      oxyROMon is a cross-platform opinionated CLI ROM organizer written in Rust.
      Like most ROM managers, it checks ROM files against known good databases.
      It is designed with archiving in mind, as such it only supports original and lossless ROM formats.
      It can however export in various popular lossy formats, leaving the lossless ROM files untouched.
      Sorting can be done in regions mode, in so-called 1G1R mode, or both.
      Console, computer and arcade (WIP) systems are supported using Logiqx DAT files.
      The first two require No-Intro or Redump DAT files, while the latter makes use MAME or FBNeo DAT files.
    '';
    homepage = "https://github.com/alucryd/oxyromon";
    changelog = "https://github.com/alucryd/oxyromon/releases/tag/${finalAttrs.version}";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ dansbandit ];
    platforms = lib.platforms.unix;
    mainProgram = "oxyromon";
  };
})
```
