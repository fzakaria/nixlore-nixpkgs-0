From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 27 Sep 2025 15:33:47 +0000
Message-ID: <438559.c3341863861@nixpkgs.nixlore.dev>
In-Reply-To: <438559@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#issuecomment-3341863861
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explaining the rebuilds:
- `vimPluginsUpdater`references itself: https://github.com/NixOS/nixpkgs/blob/9c9d1a8894809b36f973a2121345f0393af270de/pkgs/applications/editors/vim/plugins/utils/updater.nix#L46
- `nixpkgs-manual`: ~~didn't check, but easily explained by changing some examples in markdown files~~ I don't think nixf-diagnose currently runs for markdown files. Maybe this self-reference is the cause: https://github.com/NixOS/nixpkgs/blob/9c9d1a8894809b36f973a2121345f0393af270de/doc/doc-support/package.nix#L38
- `nix-required-mounts` references itself: https://github.com/NixOS/nixpkgs/blob/9c9d1a8894809b36f973a2121345f0393af270de/pkgs/by-name/ni/nix-required-mounts/package.nix#L40
- `tests.nixos-functions.nixos-test` and `nixos-install-tools` not exactly sure, yet. I think some of these show up quite often, though (?).
