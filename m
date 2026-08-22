From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Sat, 22 Aug 2026 09:41:52 +0000
Message-ID: <536753.rc3835735014@nixpkgs.nixlore.dev>
In-Reply-To: <536753.rc3653430771@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev> <536753.rc3653430771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3835735014
X-GitHub-Login: notklea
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

I suppose these paths aren't exposed to nix, and thus can't be obtained at eval time, right?

When I tried to get the paths that they were defined by, by adding the which lines, I didn't get anything because there was no `dhcpcd`, `dhclient` or `udhcpc` at this point, nor latter, since I can't find them in the nix-index cache for things which would be in this closure (`dhcpcd` found in `dhcpcd`; `dhclient` in `freebsd.source`, and `u-root-cmds`; `udhcpc` in `busybox`, and `gns-server3`.)
