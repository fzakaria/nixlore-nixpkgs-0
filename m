From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion about auto-updating packages
Date: Thu, 04 Dec 2025 14:34:13 +0000
Message-ID: <467806.c3612552395@nixpkgs.nixlore.dev>
In-Reply-To: <467806@nixpkgs.nixlore.dev>
References: <467806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467806#issuecomment-3612552395
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I've only used the update script in the repo,

```fish
nix-shell maintainers/scripts/update.nix --argstr package $PACKAGE_NAME
```
which the [Wiki claims it runs `nix-update` underneath](https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts) and it's not to be confused with `nixpkgs-update`.

The problem I thought it had was that it required that extra [common pattern for automatic updates](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) in order to work,

```nix 
{ stdenv, nix-update-script }: 

stdenv.mkDerivation { 
  # ... 
  passthru.updateScript = nix-update-script { };  # If this would be helpful everywhere, why is it not a default?
} 
```

And I figured that given the [source](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#sources) in some cases, like `fetchgit` or `fetchFromGitHub` it's pretty easy to tell how to get the newest version, so having the better update-metadata within the source could be a better way to get all packages to support auto-update without that extra common pattern.

Sources like `fetchurl` would likely still need the power of a script, but that's because it's not well defined how to bump a version from them.

Maybe nixpkgs-update "solves" this already and doesn't need that extra `updateScript` definition to do a good guess?

I'm thinking that I also had to fix a tiny quirk with how the version was defined in the package, so maybe that was what stopped the bots from updating it. If this is the case, then why are there so many occurrences of `  passthru.updateScript = nix-update-script { };` in `pkgs/`? I think that all VCS-based sources should support auto-updates by default and most require no tweaks.
