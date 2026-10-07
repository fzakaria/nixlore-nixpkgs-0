From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebula: 1.10.3 -> 1.11.2; nixos/nebula: test UDP echo instead of ping
Date: Wed, 07 Oct 2026 00:10:31 +0000
Message-ID: <571107.rc4201653192@nixpkgs.nixlore.dev>
In-Reply-To: <571107.patch.380dacd894b9@nixpkgs.nixlore.dev>
References: <571107@nixpkgs.nixlore.dev> <571107.patch.380dacd894b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571107#discussion_r4201653192
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nebula/connectivity.nix b/nixos/tests/nebula/connectivity.nix
> @@ -429,141 +453,126 @@ in
> [...]
> -      allowToLighthouse.fail("ping -c3 -W1 10.0.100.3")
> -      allowToLighthouse.fail("ping -c3 -W1 2001:db8::3")
> +      udp_succeeds(allowFromLighthouse, "10.0.100.2")
> +      udp_succeeds(allowFromLighthouse, "2001:db8::2")
> 
> -      # allowAny can ping allowFromLighthouse now that allowFromLighthouse pinged it first
> -      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.3", timeout=10)
> -      allowAny.wait_until_succeeds("ping -c1 -W1 2001:db8::3", timeout=10)

Here and in some other places, there are no longer separate statements to check connectivity in the reverse direction, since the UDP echo setup bakes that into all of them. (This actually answered one of my initial confusions about the firewall, which was that it seemed like an asymmetric firewall just went away if you pinged across it even once and there wasn't a way to undo that. It makes more sense for the firewall exception to only last for the duration of the particular UDP or TCP exchange.)
