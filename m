From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets: add comma, nix-prefetch-github, nixos-option
Date: Fri, 21 Aug 2026 20:32:01 +0000
Message-ID: <462022.c5375069667@nixpkgs.nixlore.dev>
In-Reply-To: <462022@nixpkgs.nixlore.dev>
References: <462022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462022#issuecomment-5375069667
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I came here looking for comma with Lix, and the changes look pretty good to me! 😃
> 
> This is _probably_ be out-of-scope for this commit, but since `nix-prefetch-github` is also a Python module (or is at least defined in `pkgs/development/python-modules/nix-prefetch-github/default.nix`), should there also be a line to add it to `pkgs/top-level/python-packages.nix` like this?
> 
> ```nix
> # Basing it off of h5py-mpi's implementation, but the name could, of course, be different
> nix-prefetch-github-lix = self.nix-prefetch-github.override { nix = pkgs.lix; };
> ```
> 
> Like, I know `lixPackageSets` was supposed to solve this for top-level packages, but is that supposed to apply to modules? (not that this one is really super-dependent on it -- AFAICT, it uses Nix to parse hashes into SRI format

Perhaps `nix-prefetch-github` could be made independent of the exact Nix implementation and rely simply on the ambient PATH in that case.
