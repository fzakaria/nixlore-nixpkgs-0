From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sun, 21 Sep 2025 18:01:37 +0000
Message-ID: <444420.rc2366330051@nixpkgs.nixlore.dev>
In-Reply-To: <444420.rc2366309669@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev> <444420.rc2366309669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#discussion_r2366330051
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -62,16 +62,12 @@ The above expression is called using these arguments by default:
> [...]
>  
> -```nix
> -{
> -  libfoo = callPackage ../by-name/so/some-package/package.nix { libbar = libbar_2; };
> -}
> -```
> +This approach also has the benefit that, if the expectation of the package changes to require a different version of `libbar`, a downstream user with an override of this argument will receive an error.
> +This is comparable to a merge conflict in git: It's much better to be forced to explicitly address the conflict instead of silently keeping the override - which might lead to a different problem that is likely much harder to debug.

To put it another way, if logseq supports latest electron, it should just use latest electron instead of pinning. And if it doesn't support latest electron, then the pin is correct, and your override is at least _risky_ - hence the override interface pointing out said risk is appropriate.

Also, upstream itself has so many repeat issues where they are behind on updating the electron version:
* https://github.com/logseq/logseq/issues/8702
* https://github.com/logseq/logseq/issues/10681
* https://github.com/logseq/logseq/issues/11303
* https://github.com/logseq/logseq/issues/11378
* https://github.com/logseq/logseq/issues/11644

So if you're unhappy with that, don't use logseq IMO.

I also don't think it's that hard to change one line of code but :shrug:
