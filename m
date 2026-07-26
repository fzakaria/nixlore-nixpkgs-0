From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Sun, 26 Jul 2026 21:11:16 +0000
Message-ID: <536753.rc3653441561@nixpkgs.nixlore.dev>
In-Reply-To: <536753.patch.7504f4841890@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev> <536753.patch.7504f4841890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3653441561
X-GitHub-Login: aanderse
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

to confirm... `ifupdown-ng` with the new release _still_ not supporting a dynamic/runtime `PATH` and forces this at build time?
