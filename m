From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding support for `cargo-c`-specific hooks
Date: Tue, 20 Jan 2026 17:27:03 +0000
Message-ID: <482012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482012
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @cpu @matthiasbeyer 

While creating my [kconfq](https://github.com/synalice/kconfq) project I realised that nixpkgs does not have any hooks for the [cargo-c](https://crates.io/crates/cargo-c) cargo applet.

The applet allows one to generate a header, pkg-config file and a cdynlib with nothing but cargo (no need for extra build systems like Meson). The sequence of cargo-c commands is always the same:

```bash
cargo cbuild
cargo ctest
cargo cinstall
```

Currently, nixpkgs has 6 derivations that use cargo-c:

1. [hdr10plus](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/hd/hdr10plus/package.nix#L79) (`buildPhase`)
2. [libdovi](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/li/libdovi/package.nix#L30) (`buildPhase`)
3. ~[libimagequant](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/li/libimagequant/package.nix#L40)~ (does not have capi in the root-level crate, can't be built with the standard hook)
4. [rav1e](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/ra/rav1e/package.nix#L46) (`postBuild`)
5. [rustls-ffi](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/ru/rustls-ffi/package.nix#L45) (`buildPhase`)
6. [yara-x](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/ya/yara-x/package.nix#L34) (`postBuild`)

### `buildPhase` vs `postBuild`

3 of the existing derivations call cargo-c commands inside the `buildPhase`, while other 2 do it inside the `postBuild` phase.

From what I observed with [libdovi](https://github.com/NixOS/nixpkgs/blob/bde09022887110deb780067364a0818e89258968/pkgs/by-name/li/libdovi/package.nix#L30), replacing

```nix
buildPhase = ''
  runHook preBuild
  # `cargo cbuild` invocation
  runHook postBuild
'';

installPhase = ''
  runHook preInstall
  # `cargo cisntall` invocation
  runHook postInstall
'';

```

with

```nix
postBuild = ''
  # `cargo cbuild` invocation
'';

postInstall = ''
  # `cargo cisntall` invocation
'';
```

does not change the output of the derivation.

### Proposal

Adding cargo-c as a `nativeBuildInputs` dependency should automatically enable `cargocBuildHook`, `cargocCheckHook` and `cargocInstallHook` hooks that will be added to the `buildPhase`, `checkPhase` and `installPhase` phases.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482012
