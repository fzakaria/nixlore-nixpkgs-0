From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Tue, 02 Jun 2026 13:56:25 +0000
Message-ID: <523729.rc3341723791@nixpkgs.nixlore.dev>
In-Reply-To: <523729.rc3341622788@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev> <523729.rc3341622788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#discussion_r3341723791
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -32,6 +32,21 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
> [...]
> +  ```
> +
> +- To exclude a package from a collection, use an empty override as below:
> +  ```nix
> +  texliveBasic.withPackages (
> +    ps: with ps; [
> +      collection-bibtexextra
> +      { pname = "bib2gls"; }

> How does it work?

`.withPackages` compares packages by `pname` when resolving dependencies with `genericClosure`, which means that if two packages (true derivations or otherwise) with the same `pname` appear, only the first one gets used. Since `genericClosure` is breadth-first, packages passed directly to `.withPackages` win by default, and will be preserved when stacking `.withPackages` calls (if people ever need those).

Whether it's a good idea: I don't think there's any harm, and we don't have any other way of overriding TeX Live packages at the moment. I may be able to make `texlive.pkgs` overlayable(?) but it still wouldn't help replacing a single package in a pinch.
