From: "FrandSX" <FrandSX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: plasticscm-client-gui
Date: Sun, 04 Jan 2026 14:06:40 +0000
Message-ID: <476860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476860
X-GitHub-Login: FrandSX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Added plasticscm-client-gui into configuration.nix

  environment.systemPackages = with pkgs; [
    plasticscm-client-gui
  ];

sudo nixos-rebuild switch fails with hash mismatch errors

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: configurePhase
error: hash mismatch in fixed-output derivation '/nix/store/my8ydh8xagq6z1vxchpx3h1qgdfk1jgv-plasticscm-client-gui_11.0.16.9791_amd64.deb.drv':
         specified: sha256-sSabW3j9h9uNQSwWKvAH+3D9lRWvMRYcuITDonD7Inw=
            got:    sha256-cilxGuy5Y6t/UImje0625qrfwgNp1gp7qKA1fpPcw2g=
error: Cannot build '/nix/store/amvq2m3nl2jgvd936mdch91py4iqaysd-plasticscm-client-gui-unwrapped-11.0.16.9791.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j3cbj48a8rf8sbr412f7xic23paw7pq0-plasticscm-client-gui-unwrapped-11.0.16.9791
error: Cannot build '/nix/store/41b8a2fbhp2jr00750swlfb6mk5mw14x-plasticscm-client-gui-11.0.16.9791.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lrbdpj4hx9vyyyjlf9dmkv2jz39ihzbj-plasticscm-client-gui-11.0.16.9791
error: Cannot build '/nix/store/kzi8mv3gc0zsg7jg0fxf21njlwa4zf1f-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/navgys806q6qgxs9x2h14yj6bfsd7k1l-system-path
error: Cannot build '/nix/store/xiy4mpv1hz13vc2fsp5knmycjsq4yc8d-nixos-system-nixos-25.11.3202.30a3c519afcf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dyk36a0wr2m8cbrhdnsqprvvqk7bkmrq-nixos-system-nixos-25.11.3202.30a3c519afcf
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 102.
```
### Additional context

I've locally fixed this by overriding the hashes:
```
  nixpkgs.overlays = [
    (self: super: {
      plasticscm-theme = super.plasticscm-theme.overrideAttrs (old: {
        src = super.fetchurl {
          url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-theme_11.0.16.9791_amd64.deb";
          hash = "sha256-gs9XGqpgxWue+Cke8x5FeyUDfQK8R/IrwWP59NRmubI=";
        };
      });

      plasticscm-client-core-unwrapped = super.plasticscm-client-core-unwrapped.overrideAttrs (old: {
        src = super.fetchurl {
          url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-client-core_11.0.16.9791_amd64.deb";
          hash = "sha256-/tfZLJ3a/6Jdk3opRKs+3/l09bFViN7/YuQ0hxVy4J8=";
        };
      });

      plasticscm-client-core = super.plasticscm-client-core.overrideAttrs (old: {
        src = super.fetchurl {
          url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-client-core_11.0.16.9791_amd64.deb";
          hash = "sha256-/tfZLJ3a/6Jdk3opRKs+3/l09bFViN7/YuQ0hxVy4J8=";
        };
      });

      plasticscm-client-gui-unwrapped = super.plasticscm-client-gui-unwrapped.overrideAttrs (old: {
        src = super.fetchurl {
          url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-client-gui_11.0.16.9791_amd64.deb";
          hash = "sha256-cilxGuy5Y6t/UImje0625qrfwgNp1gp7qKA1fpPcw2g=";
        };
      });

      plasticscm-client-gui = super.plasticscm-client-gui.overrideAttrs (old: {
        src = super.fetchurl {
          url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-client-gui_11.0.16.9791_amd64.deb";
          hash = "sha256-cilxGuy5Y6t/UImje0625qrfwgNp1gp7qKA1fpPcw2g=";
        };
      });
    })
  ];
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.3202.30a3c519afcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - nixpkgs: `/nix/store/2ax5fc7s1w96xkav8kjmp29g9gb1sd1y-nixos-25.11/nixos`

### Notify maintainers

@musjj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476860
