From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Partially fix cross compilation for Zig
Date: Mon, 10 Nov 2025 06:21:08 +0000
Message-ID: <438621.rc2508897412@nixpkgs.nixlore.dev>
In-Reply-To: <438621.rc2508835235@nixpkgs.nixlore.dev>
References: <438621@nixpkgs.nixlore.dev> <438621.rc2508835235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621#discussion_r2508897412
X-GitHub-Login: dramforever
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

Oh, I can fix that, but passing `-Dtarget` at all breaks DT_RUNPATH on at least Linux, so that's still a problem
