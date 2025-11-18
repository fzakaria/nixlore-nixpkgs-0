From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: allow hard-coding container veth MAC address & add IPv6 SLAAC test case
Date: Tue, 18 Nov 2025 12:22:19 +0000
Message-ID: <462775.rc2537954048@nixpkgs.nixlore.dev>
In-Reply-To: <462775.patch.a2cd0a2cf7ea@nixpkgs.nixlore.dev>
References: <462775@nixpkgs.nixlore.dev> <462775.patch.a2cd0a2cf7ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462775#discussion_r2537954048
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -499,6 +518,7 @@ let
>      hostAddress6 = null;
>      localAddress = null;
>      localAddress6 = null;
> +    macAddress = null;

The host-side of the interface has his own unique MAC address as well, one day we might want to add the possibility to customize it as well.

Have you considered naming this option `localMacAddress`, following the pattern of IP addresses?
