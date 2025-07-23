From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Wed, 23 Jul 2025 22:19:07 +0000
Message-ID: <427528.rc2226837416@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2226668788@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2226668788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2226837416
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -123,30 +106,92 @@ let
> [...]
> +          "CAP_NET_RAW"
> +        ];
> +        CapabilityBoundingSet = [
> +          "CAP_NET_ADMIN"
> +          "CAP_NET_RAW"
> +        ];
> +        RootDirectory = "/run/wpa_supplicant";
> +        RootDirectoryStartOnly = true;

I'm not familiar with this option: what's the difference?
