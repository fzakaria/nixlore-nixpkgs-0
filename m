From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 23 Oct 2025 17:12:28 +0000
Message-ID: <452306.rc2456175831@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2456175831
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -751,14 +756,17 @@ stdenvNoCC.mkDerivation {
> [...]
> -      done
> -      for dir in ${gccForLibs}/include/c++/*/${targetPlatform.config}; do
> -        include -isystem "$dir" >> $out/nix-support/libcxx-cxxflags
> -      done
> -    ''
> +    +
> +      optionalString
> +        (libcxx == null && isClang && (cc.langCC or false) && (useGccForLibs && gccForLibs.langCC or false))

Hmm, I guess we should probably drop the `gccForLibs.langCC` in that case?

```suggestion
        (libcxx == null && isClang && useGccForLibs && (cc.langCC or false))
```

Though it’s a bit of a weird condition to begin with, so I’m not totally sure…
