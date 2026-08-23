From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Sun, 23 Aug 2026 16:33:20 +0000
Message-ID: <536753.rc3839016000@nixpkgs.nixlore.dev>
In-Reply-To: <536753.rc3653430771@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev> <536753.rc3653430771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3839016000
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

We can expose those to nix and replace every imperative path with proper derivation executable in all runtime executors, but that would make ifupdown-ng derivation carry around all optional dependencies that can just be dynamically included in PATH (by systemd service for example).

Currently implementing https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3699521028 to get rid of with* flags
