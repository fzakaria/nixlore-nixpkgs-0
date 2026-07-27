From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Mon, 27 Jul 2026 15:26:26 +0000
Message-ID: <536753.rc3658560745@nixpkgs.nixlore.dev>
In-Reply-To: <536753.rc3653441561@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev> <536753.rc3653441561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3658560745
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifupdown-ng/package.nix b/pkgs/by-name/if/ifupdown-ng/package.nix
> @@ -5,41 +5,77 @@
> [...]
> +          ++ lib.optional withPPP ppp
> +          ++ lib.optional withWireguard wireguard-tools
> +          ++ lib.optional withEthtool ethtool
> +          ++ lib.optional withBatman batctl
> +          ++ lib.optionals withWifi [
> +            wpa_supplicant
> +            wirelesstools
> +          ]

Yes, latest upstream code [still uses hardcoded _PATH_STDPATH](https://github.com/ifupdown-ng/ifupdown-ng/blob/60777d0f33453335761e8ab94359e6b31a4c8c1a/libifupdown/lifecycle.c#L168)
