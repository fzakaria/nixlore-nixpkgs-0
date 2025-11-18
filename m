From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: allow hard-coding container veth MAC address & add IPv6 SLAAC test case
Date: Tue, 18 Nov 2025 18:49:23 +0000
Message-ID: <462775.rc2539315398@nixpkgs.nixlore.dev>
In-Reply-To: <462775.rc2537954048@nixpkgs.nixlore.dev>
References: <462775@nixpkgs.nixlore.dev> <462775.rc2537954048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462775#discussion_r2539315398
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

I changed the option to be named `localMacAddress` to be consistent with the other options. I did not end up adding a `hostMacAddress` option, as the veth pair gets created by `systemd-nspawn` and I don't know how to set its address reliably, during early initialization. So I'd leave this problem for a follow-up PR, if anybody actually has a need for that.
