From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: can't run actions that contain hashFiles() function
Date: Tue, 29 Sep 2026 00:31:52 +0000
Message-ID: <566909.c5881327294@nixpkgs.nixlore.dev>
In-Reply-To: <566909@nixpkgs.nixlore.dev>
References: <566909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566909#issuecomment-5881327294
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who might experienced this issue, this is workaround that works for me:

On shell type:
```sh
nix-channel --add https://channels.nixos.org/nixos-25.11 nixos-2511
nix-channel --update
```
in `/etc/nixos/configuration.nix` add:
```nix
  nixpkgs = {
    config.packageOverrides = pkgs: {
      nixos-2511 = import <nixos-2511> { config = config.nixpkgs.config; };
    };
    overlays = [
      (final: prev: {
        github-runner = prev.github-runner.overrideAttrs (finalAttrs: previousAttrs: {
          preCheck = previousAttrs.preCheck + ''
            ln -s ${final.nixos-2511.nodejs_20} _layout/externals/node20
          '';
          postInstall = previousAttrs.postInstall + ''
            ln -s ${final.nixos-2511.nodejs_20} $out/lib/externals/node20
          '';
        });
      })
    ];
  };
```
---

Edit: a simpler version based on the github runner fix. Instead of using older nixpkgs with working nodejs 20 we just link nodejs 24 as nodejs 20:

in `/etc/nixos/configuration.nix` add:
```nix
  nixpkgs = {
    overlays = [
      (final: prev: {
        github-runner = prev.github-runner.overrideAttrs (finalAttrs: previousAttrs: {
          preCheck = previousAttrs.preCheck + ''
            ln -s ${final.nodejs_24} _layout/externals/node20
          '';
          postInstall = previousAttrs.postInstall + ''
            ln -s ${final.nodejs_24} $out/lib/externals/node20
          '';
        });
      })
    ];
  };
```
