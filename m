From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzham: 1.0 -> 1.0-unstable-2023-05-14
Date: Tue, 04 Nov 2025 19:16:34 +0000
Message-ID: <455885.rc2491783060@nixpkgs.nixlore.dev>
In-Reply-To: <455885.rc2491743184@nixpkgs.nixlore.dev>
References: <455885@nixpkgs.nixlore.dev> <455885.rc2491743184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455885#discussion_r2491783060
X-GitHub-Login: iedame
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

I was actually confused by the old package definition and the failed install after applying the cmake fix, that is the reason I added the long explanation in the PR message to make sure the package works as intended. Makes sense! Changes applied, thank you!
