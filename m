From: "twoolie" <twoolie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages.miopen: strip dependency on prebuilt kernels for hardware that's not requested
Date: Mon, 26 Jan 2026 13:14:07 +0000
Message-ID: <484006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484006
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates for a machine with `nixpkgs.config.rocmSupport = true;` take a long time as it needs to download lost of kdb files for graphics hardware I don't have.

``` bash
$ for file in /nix/store/kya1vgri5sz2ryng3vycry5dq1lga8gw-miopen-6.4.3/share/miopen/db/* ; do
  if [[ -L $file ]] ; then du -h $(readlink $file) ; fi;
done
711M    /nix/store/dvjl812q3wjq5hpgl42jxq9wr3sq0qnb-miopen-gfx1030.kdb
506M    /nix/store/4kbl1sk7rx6gk4ksbsgxh3jc2vin3bas-miopen-gfx900.kdb
595M    /nix/store/0fczw57w29p4z06f2nmhhnprnyg5pwkp-miopen-gfx906.kdb
607M    /nix/store/ad9d03b3p73ikaqc1z0g5w3p8pp9vq2s-miopen-gfx908.kdb
560M    /nix/store/mxql1m3d0ayn7mpmzc1d2hawxyyr8azc-miopen-gfx90a.kdb
```

This PR simply allows you to omit linking in these huge files by using the `rocmPackages.gfxXXXX` subsets, and not have to download/update files for architectures you don't have. 

```nix
{ pkgs, ... }:
let rocmPackages = pkgs.rocmPackages.gfx1102;
in {
  nixpkgs.config.rocmSupport = true;
  hardware.graphics.extraPackages = [ rocmPackages.clr.icd ];
  environment.systemPackages = [ pkgs.clinfo ];
  systemd.tmpfiles.rules = [
    "L+    /opt/rocm/hip   -    -    -     -    ${rocmPackages.clr}"
  ];
}
```

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/484006
base-commit: 5f045c6389bbe72b36f2e25ef59196ab2eb49e10
