From: "danielo515" <danielo515@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linear: no bin/ launcher, `nix run nixpkgs#linear` fails on darwin
Date: Tue, 04 Aug 2026 14:33:55 +0000
Message-ID: <549164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549164
X-GitHub-Login: danielo515
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue description

`linear` (pkgs/by-name/li/linear/package.nix) cannot be executed with `nix run` on darwin. The derivation only copies the app bundle into `$out/Applications/Linear.app` and creates no `bin/` entry, so `nix run` tries to execute a path that does not exist:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:NixOS/nixpkgs/nixos-unstable#linear
error: unable to execute '/nix/store/5mqrnxnp45ykwspyqgii3zbins9c7lsl-linear-1.31.1/bin/linear': No such file or directory
```

The package itself builds fine and the bundle is intact (`codesign -v --deep` passes, `Contents/MacOS/Linear` executes), so this is only about the missing launcher:

```
$ ls result/
Applications
$ ls result/Applications/
Linear.app
```

### Suggested fix

Add a small launcher so `nix run`/`meta.mainProgram` work, e.g. in `installPhase`:

```nix
mkdir -p $out/bin
makeWrapper $out/Applications/Linear.app/Contents/MacOS/Linear $out/bin/linear
```

(or a script that does `open -na "$out/Applications/Linear.app"` if launching through LaunchServices is preferred), plus `meta.mainProgram = "linear";`.

### Steps to reproduce

1. On an aarch64-darwin machine: `NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:NixOS/nixpkgs/nixos-unstable#linear`

### Technical details

- system: aarch64-darwin (macOS, Apple M4 Pro)
- nixpkgs: github:NixOS/nixpkgs/e72e4f299401a3689d4b3d5fc6496b11db7064eb (nixos-unstable)
- package version: linear-1.31.1

### Notify maintainers

@iniw @pradyuman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549164
