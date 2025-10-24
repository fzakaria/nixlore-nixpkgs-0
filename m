From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 24 Oct 2025 08:01:08 +0000
Message-ID: <452306.rc2459235318@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2456175831@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2456175831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2459235318
X-GitHub-Login: Acture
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

I think `gccForLibs` probably comes from previous code from `staging`, so I left it there.
