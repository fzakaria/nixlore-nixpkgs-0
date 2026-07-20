From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.5.1 -> 2.5.2
Date: Mon, 20 Jul 2026 11:57:23 +0000
Message-ID: <543686.rc3614079062@nixpkgs.nixlore.dev>
In-Reply-To: <543686.patch.d9e5fe493950@nixpkgs.nixlore.dev>
References: <543686@nixpkgs.nixlore.dev> <543686.patch.d9e5fe493950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543686#discussion_r3614079062
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
> @@ -34,9 +33,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    cargo build --features=standalone,test
> +    cargo build --features=test --bin mock_binary --bin crash_binary
> +    cargo build --features=standalone,test --bin owner_lock_holder
> +
> +    mkdir -p target/debug
> +    for bin in mock_binary crash_binary owner_lock_holder; do
> +      ln -sf "../${stdenv.hostPlatform.config}/debug/$bin" "target/debug/$bin"
> +    done

This change is not necessary, and you can build the service without this change.
