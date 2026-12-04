From: "MisterKartoffel" <MisterKartoffel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd-fonts.monaspace: typo causes font to install as "Monaspice"
Date: Fri, 04 Dec 2026 11:59:05 +0000
Message-ID: <596749.c7410813293@nixpkgs.nixlore.dev>
In-Reply-To: <596749@nixpkgs.nixlore.dev>
References: <596749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596749#issuecomment-7410813293
X-GitHub-Login: MisterKartoffel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see, this file is [fetched from upstream](https://github.com/NixOS/nixpkgs/blob/c555305170f8bdcc9d420912c04cdf3d6d61d08c/pkgs/data/fonts/nerd-fonts/update.py#L65-L81), where [the same name shows up](https://github.com/ryanoasis/nerd-fonts/blob/bbb2db23a131139161d66a9b526a6fdc79875c92/bin/scripts/lib/fonts.json#L744) in v3.5.0 (the version currently in nixos-unstable), and [also in master](https://github.com/ryanoasis/nerd-fonts/blob/adbd16ab7ca911eaca7ce3b0f2b7994207c7ecae/bin/scripts/lib/fonts.json#L744).

It seems to me instead that the `nerd-fonts` package should be renamed, since `Monaspace` is the reserved font name, while `Monaspice` is the Nerd Font codename, as can be seen with other fonts like `intel-one-mono` vs. `nerd-fonts.intone-mono`, `cascadia-code` vs. `nerd-fonts.caskaydia-cove`, and so on.

And this should happen as soon as v3.5.1 hits, since the `caskName` (where the package name is derived from [here](https://github.com/NixOS/nixpkgs/blob/c555305170f8bdcc9d420912c04cdf3d6d61d08c/pkgs/data/fonts/nerd-fonts/default.nix#L38)) has been [fixed](https://github.com/ryanoasis/nerd-fonts/commit/588d15e02c52b45c3e979d7b70c822b8dc836867).
