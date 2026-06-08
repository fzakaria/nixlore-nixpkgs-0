From: "crmne" <crmne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Mon, 08 Jun 2026 11:40:22 +0000
Message-ID: <524473.c4648581543@nixpkgs.nixlore.dev>
In-Reply-To: <524473@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473#issuecomment-4648581543
X-GitHub-Login: crmne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this to 1.7.0 and addressed the latest review comments:

- squashed the package version updates into a single `hyprmoncfg: init at 1.7.0` commit after the maintainer-list commit
- changed `buildinfo.Commit` to `0000000`
- changed `meta.changelog` to use `${finalAttrs.src.tag}`

Local validation:

- `nix-instantiate --parse pkgs/by-name/hy/hyprmoncfg/package.nix` equivalent against the package expression passed in `nixos/nix:latest`
- evaluated `pkgs.callPackage ./package.nix {}` against current `github:NixOS/nixpkgs` and confirmed version `1.7.0`

I started a full Dockerized build as well, but stopped it while it was building the large Hyprland native check input closure; I will rely on the PR checks / nixpkgs-review for the full validation.
