From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 23 Oct 2025 17:08:28 +0000
Message-ID: <452306.rc2456148092@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2456148092
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -568,10 +568,15 @@ stdenvNoCC.mkDerivation {
> [...]
>    + optionalString cc.langFortran or false ''
> +      if [ -e $ccPath/${targetPrefix}gfortran ]; then
>      wrap ${targetPrefix}gfortran $wrapper $ccPath/${targetPrefix}gfortran
>      ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}g77
>      ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}f77
>      export named_fc=${targetPrefix}gfortran
> +      elif [ -e $ccPath/flang ]; then
> +        wrap ${targetPrefix}flang $wrapper $ccPath/flang

```suggestion
        wrap ${targetPrefix}flang $wrapper $ccPath/${targetPrefix}flang
```

(I wonder if we might want to include an `f77` symlink here for portability. Not a blocker, though – but e.g. we prefer to use generic `cc` for C compilers and patch builds appropriately, so if there is a consistent name we could use for a Fortran compiler that would be great. I suppose `f77` is language‐version‐specific, though, so for newer Fortrans we’d have this problem anyway… maybe we’ll need to coin an `fc` or something ourselves for this later.)
