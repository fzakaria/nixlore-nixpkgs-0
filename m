From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: fix incorrect CPU compatibility claims in isCompatible
Date: Sun, 19 Apr 2026 05:38:53 +0000
Message-ID: <509796.rc3106340118@nixpkgs.nixlore.dev>
In-Reply-To: <509796.rc3104824217@nixpkgs.nixlore.dev>
References: <509796@nixpkgs.nixlore.dev> <509796.rc3104824217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509796#discussion_r3106340118
X-GitHub-Login: siraben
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

armv7m is not a normal linux target, but for microcontrollers. So in general it's not expected that an armv7m binary can just execute on armv7l. It overlaps for a subset of instructions but in general I think it's not compatible. Not an ARM expert though.
