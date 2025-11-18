From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: allow hard-coding container veth MAC address & add IPv6 SLAAC test case
Date: Tue, 18 Nov 2025 17:07:50 +0000
Message-ID: <462775.rc2539025146@nixpkgs.nixlore.dev>
In-Reply-To: <462775.rc2537954048@nixpkgs.nixlore.dev>
References: <462775@nixpkgs.nixlore.dev> <462775.rc2537954048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462775#discussion_r2539025146
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -499,6 +518,7 @@ let
>      hostAddress6 = null;
>      localAddress = null;
>      localAddress6 = null;
> +    macAddress = null;

This makes sense! I initially only conceived of the host-side veth interface to be attached to a bridge, and under that model the MAC address of the host-side interface shouldn't actually matter. But I forgot about the fact that you can also not attach the interface to a bridge, in which case the MAC address of the host-side interface does matter. ~~We might as well add that option as of this PR, and use the `ve-<<container name>>` interface in the SLAAC integration test.~~
