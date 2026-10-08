From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Thu, 08 Oct 2026 23:49:13 +0000
Message-ID: <566925.rc4225288314@nixpkgs.nixlore.dev>
In-Reply-To: <566925.rc4204332704@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev> <566925.rc4204332704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#discussion_r4225288314
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -5,42 +5,97 @@
> [...]
> +        ;
> +      hash = finalAttrs.cargoHash;
> +    }).overrideAttrs
> +      (previousAttrs: {
> +        buildCommand = previousAttrs.buildCommand + ''
> +          chmod +w "$out/source-registry-0/opusic-sys-0.7.5/Cargo.toml"
> +          substituteInPlace "$out/source-registry-0/opusic-sys-0.7.5/Cargo.toml" \
> +            --replace-fail 'default = ["bundled"]' 'default = []'

This one is easy: default opusic-sys mode is bundled and we want to use nixpkgs opus.
