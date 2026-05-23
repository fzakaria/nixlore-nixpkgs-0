From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 23 May 2026 21:10:48 +0000
Message-ID: <461881.rc3293486683@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3293486683
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +      "x86_64-linux"
> +      "i686-linux"
> +      "riscv64-linux"
> +      "powerpc64le-linux"
> +    ]
> +    ++ [
> +      "x86_64-freebsd"
> +    ]

It feels like we're over-thinking "support" here. If you're happy to include all of `darwin` and `windows`, then I think for simplicity it is fair to also just list `lib.platforms.linux`, rather than trying to list only the exact linux platforms that are definitely working.
