From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: fix incorrect CPU compatibility claims in isCompatible
Date: Sat, 18 Apr 2026 07:54:11 +0000
Message-ID: <509796.rc3104824217@nixpkgs.nixlore.dev>
In-Reply-To: <509796.patch.34109687c785@nixpkgs.nixlore.dev>
References: <509796@nixpkgs.nixlore.dev> <509796.patch.34109687c785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509796#discussion_r3104824217
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -449,19 +449,17 @@ rec {
> [...]
> +      (b == armv6l && isCompatible a armv7l)
>  
>        # ARMv7
>        (b == armv7l && isCompatible a armv7a)
>        (b == armv7l && isCompatible a armv7r)
> -      (b == armv7l && isCompatible a armv7m)
> +      (b == armv7m && isCompatible a armv7a)
> +      (b == armv7m && isCompatible a armv7r)

Is it correct that armv7l can't execute armv7m?
