From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret2: init module
Date: Sun, 09 Aug 2026 16:54:03 +0000
Message-ID: <512297.rc3744535409@nixpkgs.nixlore.dev>
In-Reply-To: <512297.patch.6c74807efcf5@nixpkgs.nixlore.dev>
References: <512297@nixpkgs.nixlore.dev> <512297.patch.6c74807efcf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512297#discussion_r3744535409
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret2.md b/nixos/modules/services/networking/zapret2.md
> @@ -0,0 +1,245 @@
> [...]
> +    # lists will bypass processing completely. No profile can ever match ports
> +    # not on this list, since they are not even passed to Zapret2. By default
> +    # these are both `null`, meaning connections to all ports are passed.
> +    allowedTCPPorts = [
> +      80
> +      443
> +    ];
> +    allowedUDPPorts = [ 443 ];

These aren't "allowed" - all traffic is allowed, these are routed via Zapret. I think just `tcpPorts`/`udpPorts` would be a lot less confusing.
