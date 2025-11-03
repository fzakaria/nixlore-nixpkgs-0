From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: open up 0.59.0+ DNS forwarder port
Date: Mon, 03 Nov 2025 16:45:37 +0000
Message-ID: <458138.rc2487166590@nixpkgs.nixlore.dev>
In-Reply-To: <458138.rc2487136417@nixpkgs.nixlore.dev>
References: <458138@nixpkgs.nixlore.dev> <458138.rc2487136417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458138#discussion_r2487166590
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -502,8 +510,11 @@ in
> [...]
>              name = client.interface;
> -            value.allowedUDPPorts = optionals client.openFirewall [
> -              5353 # required for the DNS forwarding/routing to work
> +            value.allowedUDPPorts = optionals client.openInternalFirewall [
> +              # note: those should be opened up by NetBird itself, but it needs additional
> +              #  NixOS -specific debugging and tweaking before it works
> +              5353 # <0.59.0 DNS forwarder port, kept for compatibility with those clients
> +              22054 # >=0.59.0 DNS forwarder port

around  `0.59.9`+ we started listening on both ports (actually adding DNAT rules) for backwards and forwards compatibility when there are any old clients present on the network.

before this "fix" it was required to have the **whole** fleet upgraded to start listening on `22054` at all.
