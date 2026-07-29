From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackages.evil-ghostel: goes out of sync with ghostel
Date: Wed, 29 Jul 2026 00:44:39 +0000
Message-ID: <544713.c5111414994@nixpkgs.nixlore.dev>
In-Reply-To: <544713@nixpkgs.nixlore.dev>
References: <544713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544713#issuecomment-5111414994
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have fixed this in my own config with a snippet like the following:
> 
> evil-ghostel.overrideAttrs (prev: {
>   version = ghostel.version;
>   src = ghostel.src;
> })
> 
> which works because the [recipe](https://github.com/melpa/melpa/blob/master/recipes/evil-ghostel) for evil-ghostel pulls from the same github repository as ghostel. I have no idea if this solution is idiomatic or correct, but something like it could probably go into `melpa-packages.nix`

I think this is a reasonable thing to do.  We can override `melpaPackages.evil-ghostel` or add a manual package for `evil-ghostel`.  PR is welcome.
