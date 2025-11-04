From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzham: 1.0 -> 1.0-unstable-2023-05-14
Date: Tue, 04 Nov 2025 19:00:54 +0000
Message-ID: <455885.rc2491743184@nixpkgs.nixlore.dev>
In-Reply-To: <455885.patch.3cce15be8076@nixpkgs.nixlore.dev>
References: <455885@nixpkgs.nixlore.dev> <455885.patch.3cce15be8076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455885#discussion_r2491743184
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lzham/package.nix b/pkgs/by-name/lz/lzham/package.nix
> @@ -5,22 +5,35 @@
> [...]
>    installPhase = ''
> +    runHook preInstall
> +    cmake --install . --prefix=$out
> +
>      mkdir -p $out/bin
> -    cp ../bin_linux/lzhamtest $out/bin
> +    cp lzhamtest/lzhamtest $out/bin/
> +    runHook postInstall

Better (instead of `installPhase = ...`):

```nix
  postInstall = ''
    mkdir -p $out/bin
    cp lzhamtest/lzhamtest $out/bin/
  '';
```

Our cmake has a default install phase. There is no need to replace *all* of install phase, we can just add the bin install in the post phase. Sorry, I hadn't tested this until now, but this'd objectively be the more proper approach. Overriding the entire phase is more a leftover from the old package definition. I needed to double-check, but it does work.
