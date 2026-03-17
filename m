From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove use of `texlive.combine` in preparation for deprecation
Date: Tue, 17 Mar 2026 22:27:51 +0000
Message-ID: <500729.rc2949868217@nixpkgs.nixlore.dev>
In-Reply-To: <500729.patch.5e0614b93c57@nixpkgs.nixlore.dev>
References: <500729@nixpkgs.nixlore.dev> <500729.patch.5e0614b93c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500729#discussion_r2949868217
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
> @@ -63,6 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
>    # There's only the Makefile
>    dontConfigure = true;
>  
> +  outputs = [
> +    "out"
> +    "man"
> +    "tex"
> +    "doc"

```suggestion
    "texdoc"
```
Probably more appropriate, as this seems to be documentation that ends up in the texmf tree. The texdoc output behaves like the tex one. I am not familiar with the directory structure, you'll need to compare this package againsts the ones distributed on TeX Live (use the new `.withDocs` to see where the files end up).
