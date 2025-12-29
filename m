From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] git-latexdiff: 1.6.0 -> 1.7.1
Date: Mon, 29 Dec 2025 17:15:51 +0000
Message-ID: <463389.rc2651411323@nixpkgs.nixlore.dev>
In-Reply-To: <463389.rc2572946724@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev> <463389.rc2572946724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389#discussion_r2651411323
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

> The 'official' way to address this issue is to use
> 
> ```nix
> texliveFull.withPackages (_: git-latexdiff)
> ```

Indeed this:

```nix
texliveFull.withPackages (_: [git-latexdiff])
```

Works, nice to know. Thanks :).

> At any rate, I don't see how upgrading git-latexdiff can break the rest of TeX Live, so this is probably fine. I'd recommend checking if git-latexdiff has dependencies (see tlpdb.nix). Those would need to be copied over by hand.

OK I understand the concern, but indeed `git-latexdiff` is mentioned (beyond its definition), as a dependency for `collection-binextra` in `tlpdb.nix`. So I think this is not an issue.

> The only remaining concern in whether the man pages work properly. `.withPackages` does a considerable amount of work to pull man pages out of 'texdoc' containers. Have you checked that texliveFull works fine with the top level git-latexdiff when installed profile?

I just ran:

```bash
nix build --impure --expr '
  with import ./. {};
  texliveFull.withPackages (_: [git-latexdiff])
'
```

And found in `result/share/man/man1/git-latexdiff.1.gz` file and it seems to belong to version 1.7.1 according to the symlink target. So I think this is OK?
