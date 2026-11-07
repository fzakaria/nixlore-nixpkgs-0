From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tayga: fix for Linux >= 7.3.3
Date: Sat, 07 Nov 2026 14:52:35 +0000
Message-ID: <584225.rc4502275524@nixpkgs.nixlore.dev>
In-Reply-To: <584225.rc4501848812@nixpkgs.nixlore.dev>
References: <584225@nixpkgs.nixlore.dev> <584225.rc4501848812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584225#discussion_r4502275524
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -1143,12 +1143,18 @@ let
>            virtualOwner = "root";
>            mtu = 1343;
>          };
> +        networking.interfaces.tun1 = {
> +          virtual = true;
> +          virtualOwner = null;
> +          virtualGroup = "root";

Yeah, but what would you test about that in nixos? Wouldn't we just be asserting kernel behaviour then?
Maybe I didn't get what you meant exactly.
