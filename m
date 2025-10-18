From: "SolyomBalint" <SolyomBalint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.asusd: Config options get overridden by asusctl package given vie text/source fields
Date: Sat, 18 Oct 2025 16:10:27 +0000
Message-ID: <453262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453262
X-GitHub-Login: SolyomBalint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The asusd module provides configuration options to change the asusd behavior. A `source` and `text` field is provided for: LedModes, profile, fanCurves, aura, asusd and anime configs. Setting these fields results in overriding the config files found in `/etc/asusd/`. For example, given:
```nix
  services = {
    asusd = {
      enable = true;
      enableUserService = true;
      animeConfig = {
        source = "/path/custom_anime_config.ron";
      };
    };
  };
```
It will overwrite the `/etc/asusd/anime.ron` file after rebuilding the system (this is the expected behavior). However, after using asusctl, the GUI, or restarting the service this file is overridden by the defaults of the asusctl package. This way the config options are lost, and never take effect since a service restart is required.

The [asusctl](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/as/asusctl/package.nix#L96) package uses the following postPatch:
```nix
postPatch = ''
    files="
      asusd-user/src/config.rs
      asusd-user/src/daemon.rs
      asusd/src/aura_anime/config.rs
      rog-aura/src/aura_detection.rs
      rog-control-center/src/lib.rs
      rog-control-center/src/main.rs
      rog-control-center/src/tray.rs
    "
    for file in $files; do
      substituteInPlace $file --replace-fail /usr/share $out/share
    done

    substituteInPlace data/asusd.rules --replace-fail systemctl ${lib.getExe' systemd "systemctl"}
    substituteInPlace data/asusd.service \
      --replace-fail /usr/bin/asusd $out/bin/asusd \
      --replace-fail /bin/sleep ${lib.getExe' coreutils "sleep"}
    substituteInPlace data/asusd-user.service \
      --replace-fail /usr/bin/asusd-user $out/bin/asusd-user \
      --replace-fail /usr/bin/sleep ${lib.getExe' coreutils "sleep"}

    substituteInPlace Makefile \
      --replace-fail /usr/bin/grep ${lib.getExe gnugrep}

    substituteInPlace /build/asusctl-${version}-vendor/sg-0.4.0/build.rs \
      --replace-fail /usr/include ${lib.getDev glibc}/include
  '';
```
These files create the default configs the override the custom configs given in the `asusd.<config>.source` or in the `asusd.<config>.text` fields.

### Steps to reproduce

1. update nixos config with:
```nix
services = {
    asusd = {
      enable = true;
      enableUserService = true;
      animeConfig = {
        source = "/path/custom_anime_config.ron";
      };
    };
  };
```
2. Rebuild system: `sudo nixos-rebuild switch --flake .` in `/etc/nixos`
3. Check the content of `/etc/asusd/anime.ron` with `cat /etc/asusd/anime.ron`, it contains the content of `/path/custom_anime_config.ron`
4.  Restart the asusd service with: `sudo systemctl restart asusd`
5. Run `cat /etc/asusd/anime.ron` again. The contents are overridden to the default values

### Expected behaviour

The config given in the animeConfig.source field should persist, and its contents should be used by asusd

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/87ds8jf53m7n8xscxgkfgwcc8dyj1qki-stdenv-linux
copying path '/nix/store/87ds8jf53m7n8xscxgkfgwcc8dyj1qki-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`

### Notify maintainers

@K900
@aacebedo
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [ ] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453262
