From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 05 Oct 2026 21:21:48 +0000
Message-ID: <569770.rc4188951184@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4188951184
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -41,16 +45,15 @@ let
> [...]
> -          --cpu="*" \
> +          --cpu="${bunCpu}" \
> +          --os="${bunOs}" \
> +          --filter '!./' \
> +          --filter './packages/cli' \
> +          --filter './packages/desktop' \
> +          --filter './packages/app' \
>            --frozen-lockfile \

We install all CPU architectures and OSes to make the hash equal on every platform. This eliminates the need to manually update the `node_modules` hash for every system during an update.
