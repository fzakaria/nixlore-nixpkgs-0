From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Sat, 07 Feb 2026 02:22:38 +0000
Message-ID: <485742.c3863366209@nixpkgs.nixlore.dev>
In-Reply-To: <485742@nixpkgs.nixlore.dev>
References: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3863366209
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Borrowed from maintainers/scripts/check-hydra-by-maintainer.nix

That script does not look to be fully in sync with what's getting evaluated by Hydra.

> but it seems that there is way more than listed that are currently missing pname and/or version.

That script includes `tests` and some other attrs, which we filter out in the `package.json` as we do not want them to appear in search results, also misses some which we do include.

> @jopejoe1 Not sure how you computed the package list, 

I used the script in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/packages-info.nix which gets used to build the package.json distributed by `https://channels.nixos.org/${channel}/packages.json.br` with the `pname`/`version` hotfix e19bb692c26cfe31bc38e24ea9787d300002f3c1 reverted, and then I parsed the resulting json with a simple python script to filter for attrs that don't have pname or version attrs.
