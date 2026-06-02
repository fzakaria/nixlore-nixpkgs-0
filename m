From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Tue, 02 Jun 2026 14:36:09 +0000
Message-ID: <523729.rc3342034536@nixpkgs.nixlore.dev>
In-Reply-To: <523729.rc3341622788@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev> <523729.rc3341622788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#discussion_r3342034536
X-GitHub-Login: nacno-toporiame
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

Whether it's intended, something like this can be desirable in case you'd like to avoid pulling in a JDK dependency which you otherwise don't need.
If we don't consider overridable packages, another way to override collections would be to `//` the derivations/attribute sets within withPackages. This was my original suggestion before @xworld21 pointed out the current method. The mechanism is a bit more transparent but it's quite tedious to read and write.
