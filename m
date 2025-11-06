From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 06 Nov 2025 03:12:55 +0000
Message-ID: <452306.rc2496995633@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2496995633
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -751,13 +756,13 @@ stdenvNoCC.mkDerivation {
> [...]
> -      done
> +    + optionalString (libcxx == null && isClang && useGccForLibs && (cc.langCC or false)) ''
> +        for dir in ${gccForLibs}/include/c++/*; do
> +      include -cxx-isystem "$dir" >> $out/nix-support/libcxx-cxxflags
> +        done
> +        for dir in ${gccForLibs}/include/c++/*/${targetPlatform.config}; do
> +      include -cxx-isystem "$dir" >> $out/nix-support/libcxx-cxxflags
> +        done

Non-blocking indent suggestion.

```suggestion
      for dir in ${gccForLibs}/include/c++/*; do
        include -cxx-isystem "$dir" >> $out/nix-support/libcxx-cxxflags
      done
      for dir in ${gccForLibs}/include/c++/*/${targetPlatform.config}; do
        include -cxx-isystem "$dir" >> $out/nix-support/libcxx-cxxflags
      done
```
