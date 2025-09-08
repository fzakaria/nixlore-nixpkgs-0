From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Mon, 08 Sep 2025 06:31:58 +0000
Message-ID: <440943.rc2329264464@nixpkgs.nixlore.dev>
In-Reply-To: <440943.rc2328869780@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev> <440943.rc2328869780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#discussion_r2329264464
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1586,6 +1586,63 @@ let
> [...]
> +                "([0-9a-fA-F]{1,4}:){1,2}(:[0-9a-fA-F]{1,4}){1,5}|" # 1::4:5:6:7:8, 1:2::4:5:6:7:8, 1:2::8
> +                "[0-9a-fA-F]{1,4}:((:[0-9a-fA-F]{1,4}){1,6})|" # 1::3:4:5:6:7:8, 1::8
> +                ":((:[0-9a-fA-F]{1,4}){1,7}|:)|" # ::2:3:4:5:6:7:8, ::8, ::
> +                "::(ffff(:0{1,4}){0,1}:){0,1}" # IPv4-mapped/translated prefix
> +                "((25[0-5]|(2[0-4]|1{0,1}[0-9]){0,1}[0-9])\\.){3,3}"
> +                "(25[0-5]|(2[0-4]|1{0,1}[0-9]){0,1}[0-9])|" # ::255.255.255.255, ::ffff:255.255.255.255
> +                "([0-9a-fA-F]{1,4}:){1,4}:" # IPv4-embedded prefix
> +                "((25[0-5]|(2[0-4]|1{0,1}[0-9]){0,1}[0-9])\\.){3,3}"

The sections that end with a | are generally the end of a prefix type, some prefix types were broken up into multiple lines when they had multiple discrete parts, like the IPv4-embedded prefix is spread across 3 lines, same with IPv4-mapped/translated prefix highlighted here. The example was then put on the last line for each type. I could find a way to better annotate that
