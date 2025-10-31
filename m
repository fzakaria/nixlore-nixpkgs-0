From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.getOutput: return package as-is when output is missing
Date: Fri, 31 Oct 2025 02:36:30 +0000
Message-ID: <456905.rc2479995340@nixpkgs.nixlore.dev>
In-Reply-To: <456905.patch.36a074eb62f4@nixpkgs.nixlore.dev>
References: <456905@nixpkgs.nixlore.dev> <456905.patch.36a074eb62f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456905#discussion_r2479995340
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1903,13 +1903,11 @@ rec {
>  
>      :::
>    */
> -  getOutput =
> -    output: pkg:
> -    if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
> +  getOutput = output: pkg: if pkg.outputSpecified or false then pkg else pkg.${output} or pkg;

> Well, looks like bootstrap depends on the fallback to out instead of returning the package back unchanged and with this PR contains references which is isn't allowed to 🫠

Ok here me out:


```suggestion
  getOutput = output: pkg:
    if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output}
    # THERE BE DRAGONS:
    or pkg.out
    # ^^^
    or pkg else pkg;
```
