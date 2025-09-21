From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Sun, 21 Sep 2025 20:07:25 +0000
Message-ID: <444745.c3316234137@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#issuecomment-3316234137
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It would be better if we can look into why nix-update-script failed before replacing it with a big trunk of shell script.
> 
> Agree, the proper solution would be to figure out what's going wrong and to fix the underlying issue.
> 
> But as I said, I _do not care_ how this is solved, I just _need_ this stuff to work. And the short-term fix for me is to drop `nix-update(-script`) usage…
> 
> > Regarding the failing nix-update:
> > Maybe this is caused by: [Mic92/nix-update#433](https://github.com/Mic92/nix-update/pull/433)
> 
> Probably:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/p0kp6w60lc31q67y4i3hn5mdkh0qkpzf-c680bec003e5f40175ef030a9b90c92cc2acc78a.patch.drv':
>            likely URL: https://github.com/Mic92/nix-update/commit/c680bec003e5f40175ef030a9b90c92cc2acc78a.patch
>             specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
>                   got: sha256-KUG4sPtk/igyava8LYMUjNx0HSuWH9ikGiAObULnAQ4=
>         expected path: /nix/store/d0615dmx3mw6gvfd0pww6g57z1ib095f-c680bec003e5f40175ef030a9b90c92cc2acc78a.patch
>              got path: /nix/store/wwg4kwld6k7721p5pnywvvr36bssgmji-c680bec003e5f40175ef030a9b90c92cc2acc78a.patch
> ```
> 
> > Nix now actually has an API to get hash mismatches, maybe we can use this instead (the JSON log output can now be written to Unix socket output).
> 
> "Now" meaning very recently, or "after Nix 2.3"? I use Lix system-wide.

nix-update sets nix in the PATH, so this must be caused by an overlay.
In nix 2.30 there is an `json-log-path` option that allows for more precise checksum updates:
https://github.com/NixOS/nix/blob/ab7feb38987fc4ff627c34ce09b3cadd7a44148d/doc/manual/source/release-notes/rl-2.30.md
