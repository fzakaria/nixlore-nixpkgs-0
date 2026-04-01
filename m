From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: versionCheckPhase error
Date: Wed, 01 Apr 2026 08:44:38 +0000
Message-ID: <505644.c4168510526@nixpkgs.nixlore.dev>
In-Reply-To: <505644@nixpkgs.nixlore.dev>
References: <505644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505644#issuecomment-4168510526
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried this, and it works just fine for me; logs below. Note the `2` before the `$` in the final prompt: that's [populated with `SHLVL`](https://github.com/me-and/nixcfg/blob/e4abcfee395215106ff7e461a61226ea41ca4c38/home-manager/default/bash/git-prompt-colors.sh#L18-L23) so it's indicating the final prompt is within the development subshell.

I'm guessing this might be a problem with your machine's setup; the EACCES error is the sort of thing I might expect to see there.

```
✔ adamdinwoodie@desktop-4d6hh84-nixos ~/tmp
100% Wed  1 Apr 09:39 1$ cat flake.nix
{
  description = "";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
        let
            pkgs = import nixpkgs { system = "x86_64-linux"; config.allowUnfree = true; };

        in {
            devShells = {
                default = pkgs.mkShell {
                    buildInputs = [pkgs.github-copilot-cli];
                };
            };
        });
}

✔ adamdinwoodie@desktop-4d6hh84-nixos ~/tmp
100% Wed  1 Apr 09:39 1$ nix develop
warning: creating lock file "/home/adamdinwoodie/tmp/flake.lock":
• Added input 'flake-utils':
    'github:numtide/flake-utils/11707dc2f618dd54ca8739b309ec4fc024de578b?narHash=sha256-l0KFg5HjrsfsO/JpG%2Br7fRrqm12kzFHyUHqHCVpMMbI%3D' (2024-11-13)
• Added input 'flake-utils/systems':
    'github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e?narHash=sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768%3D' (2023-04-09)
• Added input 'nixpkgs':
    'github:nixos/nixpkgs/8110df5ad7abf5d4c0f6fb0f8f978390e77f9685?narHash=sha256-D3Q07BbIA2KnTcSXIqqu9P586uWxN74zNoCH3h2ESHg%3D' (2026-03-28)

✔ adamdinwoodie@desktop-4d6hh84-nixos ~/tmp
100% Wed  1 Apr 09:40 2$
```
