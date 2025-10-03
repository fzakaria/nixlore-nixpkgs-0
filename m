From: "StoicDeveloper" <StoicDeveloper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: unexpected end-of-file while building steam-fhsenv-rootfs
Date: Fri, 03 Oct 2025 17:02:17 +0000
Message-ID: <448285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448285
X-GitHub-Login: StoicDeveloper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When installing steam as per [instructions in the wiki](https://nixos.wiki/wiki/Steam#Install), an end-of-file error is encountered while building steam-fhsenv-rootfs, and the steam build cannot proceed.

Note that running `nix-store --verify --check-contents --repair` had no effect.

### Steps to reproduce

1) Add the following lines to nixos configuration file:
```
programs.steam = {
  enable = true;
  remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
  dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
  localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
};
```
2) Rebuild the system
```
sudo nixos-rebuild switch --flake ~/.config/nix/#shiny
```

### Expected behaviour

Steam should build

### Screenshots

_No response_

### Relevant log output

```console
error (ignored): error: unexpected end-of-file
error (ignored): error: interrupted by the user
error: unexpected end-of-file
error: builder for '/nix/store/9h9qw5ng5gs1r8x5pjna198031hvz8qs-steam-fhsenv-rootfs.drv' failed with exit code 1;
       last 1 log lines:
       > error: filesystem error: symlink_status: Input/output error [/nix/store/.links/15lpjbn30vdz0b5m0rqpl0m4k5qz4qcafrr3f31nk83ihbw0ifg2]
       For full logs, run:
         nix log /nix/store/9h9qw5ng5gs1r8x5pjna198031hvz8qs-steam-fhsenv-rootfs.drv
error: 1 dependencies of derivation '/nix/store/qm8803p5125f3jflhi9vmby99c6mpv66-steam-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xxdygyl9g2ywpyfv7571blajqlhrblhw-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nfapaf42vkwjrh24svzffrknhr73ld8m-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a9pldpyvl9rwxzma6hz4sa0c7r2syg63-nixos-system-shiny-25.05.20251001.5b5be50.drv' failed to build
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.05 (Warbler), 25.05.20250925.25e53aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/vsa2x9ddj2gw260mj0v2ww4iwfny17vf-source`




### Notify maintainers

@Atemu 
@K900 
@mkg20001 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448285
