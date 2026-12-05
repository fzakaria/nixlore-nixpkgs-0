From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.bench: jailbreak for optparse-applicative 0.19
Date: Sat, 05 Dec 2026 19:43:50 +0000
Message-ID: <597702.rc4812980693@nixpkgs.nixlore.dev>
In-Reply-To: <597702.rc4812227243@nixpkgs.nixlore.dev>
References: <597702@nixpkgs.nixlore.dev> <597702.rc4812227243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597702#discussion_r4812980693
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1624,6 +1624,9 @@ with haskellLib;
>    # Patch from https://github.com/gtk2hs/gtk2hs/pull/349
>    glib = appendPatches [ ./patches/glib-support-rts-at-least-9.12.3-and-9.14.patch ] super.glib;
> 
> +  # Too strict upper bound on optparse-applicative (<0.19)
> +  bench = doJailbreak super.bench;
> +

> Is there an upstream issue that we can link to in a comment and if not can you open one?

I upstreamed the previous `appendPatch` patch in https://github.com/Gabriella439/bench/pull/55.

The pending PR is linked exactly like in the comment directly following my hunk in this PR:

https://github.com/NixOS/nixpkgs/blob/d2b1733fb023e0c1817705c61f23903fb4e77cce/pkgs/development/haskell-modules/configuration-common.nix#L1627-L1629
