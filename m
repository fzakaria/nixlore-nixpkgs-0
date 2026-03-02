From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 02 Mar 2026 08:09:55 +0000
Message-ID: <452306.rc2871062550@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2871062550
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -568,10 +568,15 @@ stdenvNoCC.mkDerivation {
> [...]
> -    export named_fc=${targetPrefix}gfortran
> +    if [ -e $ccPath/${targetPrefix}gfortran ]; then
> +      wrap ${targetPrefix}gfortran $wrapper $ccPath/${targetPrefix}gfortran
> +      ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}g77
> +      ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}f77
> +      export named_fc=${targetPrefix}gfortran
> +    elif [ -e $ccPath/flang ]; then
> +      wrap ${targetPrefix}flang $wrapper $ccPath/${targetPrefix}flang

In the Fortran wrapping branch, the existence check uses `$ccPath/flang`, but the wrapped program path passed to `wrap` is `$ccPath/${targetPrefix}flang`. When `targetPrefix` is non-empty (cross builds), this will try to wrap a non-existent binary and break compiler wrapper creation. Use the same path for both (typically wrap `${targetPrefix}flang` but point `prog` at `$ccPath/flang`, mirroring the clang wrapping above), or check for `$ccPath/${targetPrefix}flang` if that’s what you intend to execute.
```suggestion
      wrap ${targetPrefix}flang $wrapper $ccPath/flang
```
