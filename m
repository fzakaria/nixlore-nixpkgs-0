From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitkraken: 12.1.0 -> 12.1.1
Date: Tue, 12 May 2026 17:45:45 +0000
Message-ID: <518332.c4433202000@nixpkgs.nixlore.dev>
In-Reply-To: <518332@nixpkgs.nixlore.dev>
References: <518332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518332#issuecomment-4433202000
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the process there? How often does it run? I've just been sending in PRs whenever GitKraken prompts me there's an update.

_@TurnrDev, behold the army of links!_

The process uses [`passthru.updateScript`](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript) to run a [custom Bash script](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/gi/gitkraken/update.sh) which handles update checks using [nix-hash](https://nix.dev/manual/nix/latest/command-ref/nix-hash)/[nix-prefetch-url](https://nix.dev/manual/nix/latest/command-ref/nix-prefetch-url) and [`update-source-version`](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/common-updater/scripts/update-source-version) from the [`common-updater-scripts` package](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/common-updater/scripts.nix).

In short, the script downloads latest releases from Gitkraken servers (for all supported architectures), computes the hash of extracted tarballs and updates the `package.nix` file accordingly. If there are changes to the file, it means there's an update and a PR is automatically opened ([example](https://github.com/NixOS/nixpkgs/pull/517135)). This process uses the [automatic package update script](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/maintainers/scripts/update.nix), which runs a [Python program](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.py) to handle everything automatically.

Sorry for all these links :sweat_smile:, hope it helps!
