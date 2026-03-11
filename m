From: "averagelevel" <averagelevel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sing-box: `services.sing-box.package` tight coupling with service itself may break service functionality
Date: Wed, 11 Mar 2026 06:20:34 +0000
Message-ID: <498735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498735
X-GitHub-Login: averagelevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

## Motivation
The `services.sing-box.package` option is intended to allow users to override the binary used by the service. However, the current module implementation is tightly coupled with the internal directory structure of the default Nixpkgs derivation. 

If a user provides a custom or minimal package (such as a static binary from upstream releases or a cross-compiled version), the service fails to start or operates with broken permissions because it loses the underlying systemd unit files and DBus/Polkit policies.

## The Problem
The module currently relies on the package to provide its own systemd units and environment configuration:

https://github.com/NixOS/nixpkgs/blob/c45d41675e5072a56002f2ff5608908c413fc575/nixos/modules/services/networking/sing-box.nix#L44-L47

When a user provides a custom derivation like the following, the service may fail:
```
sb-static = pkgs.stdenv.mkDerivation rec {
    pname = "sing-box-static";
    version = "1.13.2";
    src = pkgs.fetchurl {
      url = "[https://github.com/SagerNet/sing-box/releases/download/v$](https://github.com/SagerNet/sing-box/releases/download/v$){version}/sing-box-${version}-linux-amd64-musl.tar.gz";
      sha256 = "sha256-frn0nm2jzdObDayaWbSYCnIvgwZQRBIo1TEisS0O24s=";
    };
    sourceRoot = "sing-box-${version}-linux-amd64-musl";
    installPhase = ''
      mkdir -p $out/bin
      install -m755 sing-box $out/bin/sing-box
    '';
  };
```
## Consequences:
Since the custom package doesn't have `lib/systemd/system/sing-box.service`, `systemd.packages` finds nothing. The generated NixOS override has no base unit to attach to.

### Steps to reproduce

Import this in your system configuration, then run `nixos-rebuild switch`
```
{ pkgs, ... }: let
  sb-static = pkgs.stdenv.mkDerivation rec {
    pname = "sing-box-static";
    version = "1.13.2";

    src = pkgs.fetchurl {
      url = "https://github.com/SagerNet/sing-box/releases/download/v${version}/sing-box-${version}-linux-amd64-musl.tar.gz";
      sha256 = "sha256-frn0nm2jzdObDayaWbSYCnIvgwZQRBIo1TEisS0O24s=";
    };

    sourceRoot = "sing-box-${version}-linux-amd64-musl";

    installPhase = ''
      mkdir -p $out/bin
      install -m755 sing-box $out/bin/sing-box
    '';

    meta = {
      description = "The universal proxy platform (Static Musl Build)";
      homepage = "https://sing-box.sagernet.org/";
      platforms = [ "x86_64-linux" ];
      mainProgram = "sing-box";
    };
  };
in {
  services.sing-box = {
    enable = true;
    package = sb-static;
  };
}
```
The output of `/etc/systemd/system/sing-box.service`:
```
[Unit]
Requires=network-online.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/vnc4174wvr9mjncdj95k7kbgwxxzphwp-glibc-locales-2.42-51/lib/locale/locale-archive"
Environment="PATH=/nix/store/hlxw2q9qansq7bn52xvlb5badw3z1v8s-coreutils-9.10/bin:/nix/store/b3rx5wac9hhfxn9120xkcvdwj51mc9z2-findutils-4.10.0/bin:/nix/store/8laf6k81j9ckylrigj3xsk76j69knhvl-gnugrep-3.12/bin:/nix/store/wv7qq5yb8plyhxji9x3r5gpkyfm2kf29-gnused-4.9/bin:/nix/store/wxyn8d3m8g4fnn6xazinjwhzhzdg6wib-systemd-259/bin:/nix/store/hlxw2q9qansq7bn52xvlb5badw3z1v8s-coreutils-9.10/sbin:/nix/store/b3rx5wac9hhfxn9120xkcvdwj51mc9z2-findutils-4.10.0/sbin:/nix/store/8laf6k81j9ckylrigj3xsk76j69knhvl-gnugrep-3.12/sbin:/nix/store/wv7qq5yb8plyhxji9x3r5gpkyfm2kf29-gnused-4.9/sbin:/nix/store/wxyn8d3m8g4fnn6xazinjwhzhzdg6wib-systemd-259/sbin"
Environment="TZDIR=/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/share/zoneinfo"
ExecStart=
ExecStart=/nix/store/jzgi1m28js0dsljf5l6y2dz1l42jvzf9-sing-box-static-1.13.2/bin/sing-box -D ${STATE_DIRECTORY} -C ${RUNTIME_DIRECTORY} run
ExecStartPre=+/nix/store/hycrv8mk2cggxi157p048c0vmikx7dpp-sing-box-pre-start
Group=sing-box
RuntimeDirectory=sing-box
RuntimeDirectoryMode=0700
StateDirectory=sing-box
StateDirectoryMode=0700
User=sing-box
WorkingDirectory=/var/lib/sing-box

[Install]
WantedBy=multi-user.target
```

### Expected behaviour

Even using a custom package, it should be possible to generate a working systemd service configuration.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.15, NixOS, 26.05 (Yarara), 26.05.20260304.80bdc1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4cbg4rsanwlrgpgrw1926lxhy1723k70-source`

### Notify maintainers

@NickCao 
@Prince213 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498735
