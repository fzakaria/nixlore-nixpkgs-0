From: "TroyKomodo" <TroyKomodo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc: slow performance
Date: Sat, 14 Nov 2026 08:20:16 +0000
Message-ID: <588013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588013
X-GitHub-Login: TroyKomodo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When building a rust project through nix there is roughly a 1.5x slowdown compared to building it with the prebuilt binaries from rustup.

### Steps to reproduce

1. clone this repo https://github.com/troymoder/nix-rust-compile-times
2. run `just all`
3. wait until it finishes
4. observe the slow downs from using the default rust toolchain in nix

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

  outputs = {nixpkgs, ...}: let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
    build = rustPlatform: extra:
      rustPlatform.buildRustPackage ({
          pname = "nix-rust-compile-times";
          version = "0.1.0";
          src = pkgs.lib.fileset.toSource {
            root = ./.;
            fileset = pkgs.lib.fileset.unions [./Cargo.toml ./Cargo.lock ./src];
          };
          cargoLock.lockFile = ./Cargo.lock;
          cargoBuildFlags = ["--timings"];
          doCheck = false;
          postInstall = "cp target/cargo-timings/cargo-timing.html $out/";
        }
        // extra);
    prebuilt = pkgs.makeRustPlatform {inherit (pkgs.rust.packages.prebuilt) rustc cargo;};
  in {
    packages.x86_64-linux = {
      nixpkgs = build pkgs.rustPlatform {};
      prebuilt = build prebuilt {
        NIX_RUSTFLAGS = "-C linker-features=-lld";
      };
      prebuilt-lld = build prebuilt {};
    };
  };
}
```
### Expected behaviour

There to be minimal to no slowdown from the prebuilt binaries

### Screenshots

https://github.com/user-attachments/assets/f0a4248e-1762-4ccf-8324-df046dfdf759

https://github.com/user-attachments/assets/476b30eb-9192-4a6d-85df-79b10df77228

### Relevant log output
```console

```
### Additional context

I suspect this is due to lack of PGO/BOLT optimizations in nixpkgs compiler build. its kinda a huge issue as it ends up costing quite a lot of CPU time.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.11 (Zokor), 26.11.20261112.2074cc6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/troy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/troy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/troy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/troy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kwsb94d8w7xmkqziq86anppfx0xzqjwy-lix-2.95.4/share`
 - nixpkgs: `/nix/store/3mvbl6wb2lnf08kx93nzp5lzs5jy3186-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588013
