From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] git-latexdiff: 1.6.0 -> 1.7.1
Date: Sun, 30 Nov 2025 08:42:12 +0000
Message-ID: <463389.rc2573515400@nixpkgs.nixlore.dev>
In-Reply-To: <463389.rc2572946724@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev> <463389.rc2572946724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389#discussion_r2573515400
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
> @@ -545,6 +546,12 @@ lib.recursiveUpdate orig rec {
>      fi
>    '';
>  
> +  # Use top-level git-latexdiff's version and src. NOTE that this derivation is
> +  # still different from top-level's `git-latexdiff`, due to __structuredAttrs
> +  # enabled unconditionally. Still though this derivation produces a funcitonal
> +  # binary.
> +  inherit git-latexdiff;

> What is the reason for replacing TeX Live's own git-latexdiff with the top level one?

Because without this inheritance, `texlivePackages.git-latexdiff.version` is older then `git-latexdiff.version` - at least now, with the texlive bundles nixpkgs fetches and the version that `git-latexdiff` maintainers have last pushed to texlive's repository.

This means, that without this inheritance, the following:

```
nix shell nixpkgs#{texliveFull,git-latexdiff}
```

Will add to `$PATH` 2 different versions of `git-latexdiff`, and it is pretty confusing IMO. If you want to use the latest and greatest `git-latexdiff` in such a `nix shell`, you have to remember to specify `git-latexdiff` first...

I sort of tried to hint that in the beginning of the comment. Please tell me if you have a suggestion how to rephrase it.
