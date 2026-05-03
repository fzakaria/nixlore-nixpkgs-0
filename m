From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sun, 03 May 2026 08:28:51 +0000
Message-ID: <515904.rc3177845335@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177393429@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177393429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3177845335
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +    "192.0.2.0/24"
> +    "192.88.99.0/24"
> +    "192.168.0.0/16"
> +    "198.18.0.0/15"
> +    "198.51.100.0/24"
> +    "203.0.113.0/24"
> +    "224.0.0.0/4"
> +    "240.0.0.0/4"

This is the list of the reserved IP addresses that cannot be routed over internet. They are reserved for various reasons and router implementations usually don't handle them at all or route them in private networks only (like 10.0.0.0 etc).

Here is the list:
https://en.wikipedia.org/wiki/List_of_reserved_IP_addresses

I simply skip checking them in the nftables implementation because there is no way you could route them using Tor.
