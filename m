From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Mon, 27 Jul 2026 16:02:22 +0000
Message-ID: <536753.rc3658855354@nixpkgs.nixlore.dev>
In-Reply-To: <536753.rc3653430771@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev> <536753.rc3653430771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3658855354
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifupdown-ng/package.nix b/pkgs/by-name/if/ifupdown-ng/package.nix
> @@ -5,41 +5,77 @@
> [...]
> +            wirelesstools
> +          ]
> +        )
> +      }"'
>  
>      # remove hardcoded FHS paths from executor scripts so they use PATH lookup.
>      substituteInPlace executors/linux/dhcp \
> +      --replace-fail '-x /sbin/dhcpcd' '-x "$(which dhcpcd)"' \

`[ -x /sbin/dhcpcd ]` requires full path to executable to pass successfully.

Replacing later /sbin paths with same `which` construction will break test mocks that doCheck uses.

I could replace `[ -x /sbin/dhcpcd ]` with `command -v dhcpcd`, but `which` is still a requirement in other executors, so no dependency removal win here.
