From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 19 Oct 2026 07:46:37 +0000
Message-ID: <569770.rc4311416736@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4311416736
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -104,116 +106,89 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ''
> -    # Bun 1.4.x regressed compiled executable code splitting.
> +    # Treat prod channel as canonical service like latest
>      + ''
> -      substituteInPlace packages/opencode/script/build.ts \
> -        --replace-fail 'splitting: true,' 'splitting: false,'
> +      substituteInPlace packages/cli/src/services/service-config.ts \
> +        --replace-fail 'channel === "next"' 'channel === "next" || channel === "prod"'

Do we need that when we set the channel to `latest`?
