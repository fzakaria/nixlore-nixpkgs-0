From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Sat, 14 Nov 2026 06:18:20 +0000
Message-ID: <587981.rc4571904406@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4571904406
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114061820.uBKNU5EpkGjv1gAY_Az1yVL4YBm7j251j6b7NAhesmo@z>

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  preCheck = ''
> +    # agent_core's TLS tests build a rustls client and fail when the CA store is empty.
> +    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
> +
> +    # nixpkgs strips the binaries itself; the manifest's strip setting makes
> +    # the build and check phases disagree, which causes a rebuild during the check phase.
> +    export CARGO_PROFILE_RELEASE_STRIP=false

`CARGO_PROFILE_${cargoBuildType@U}_STRIP` is only set in the build hook: https://github.com/NixOS/nixpkgs/blob/ad22a738c75aa5bc75da9af1ce729f941e934abc/pkgs/build-support/rust/hooks/cargo-build-hook.sh#L10
and is not available in other phases. Because playit has `strip` in its `Cargo.toml`: https://github.com/playit-cloud/playit-agent/blob/bddcbed5e31e697f3b5793dedc05e934faaf6207/Cargo.toml#L39
This caused different strip flags between the build and check phases, leading to recompilation of the package for tests.
