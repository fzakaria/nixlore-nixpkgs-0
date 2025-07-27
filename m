From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Sun, 27 Jul 2025 15:23:57 +0000
Message-ID: <427528.rc2234029455@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2226668788@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2226668788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2234029455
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

It seems a bit extreme. What's the benefit of locking down /nix/store? The only thing I can think of is preventing wpa_supplicant from stealing some world-readable "secret" that went into the store.
