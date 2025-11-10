From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Partially fix cross compilation for Zig
Date: Mon, 10 Nov 2025 05:58:15 +0000
Message-ID: <438621.rc2508855086@nixpkgs.nixlore.dev>
In-Reply-To: <438621.rc2508835235@nixpkgs.nixlore.dev>
References: <438621@nixpkgs.nixlore.dev> <438621.rc2508835235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621#discussion_r2508855086
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -370,6 +370,22 @@ let
> [...]
> +                final.parsed.kernel.name;
> +            abi =
> +              {
> +                "unknown" = "none"; # e.g. x86_64-macos-none
> +              }
> +              .${final.parsed.abi.name} or final.parsed.abi.name;
> +          in
> +          args.zigTarget or "${cpu}-${os}-${abi}";

I mean, other nixpkgs libraries are compiled with darwinSdkVersion=11.3, but zig will compile with 13.0 (getting this from host probably)
