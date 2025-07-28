From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Mon, 28 Jul 2025 09:28:50 +0000
Message-ID: <427528.rc2235555824@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2226668788@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2226668788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2235555824
X-GitHub-Login: illdefined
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

> It seems a bit extreme. What's the benefit of locking down /nix/store? The only thing I can think of is preventing wpa_supplicant from stealing some world-readable "secret" that went into the store.

I believe the idea is not to hide confidential information but to reduce the set of executable code to the bare minimum required to operate the service.

Compared to other hardening features it may have a less favourable cost/benefit ratio, especially if run-time dependencies vary with configuration.
