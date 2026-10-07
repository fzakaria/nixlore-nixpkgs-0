From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebula: 1.10.3 -> 1.11.2; nixos/nebula: test UDP echo instead of ping
Date: Wed, 07 Oct 2026 00:06:13 +0000
Message-ID: <571107.rc4201630657@nixpkgs.nixlore.dev>
In-Reply-To: <571107.patch.380dacd894b9@nixpkgs.nixlore.dev>
References: <571107@nixpkgs.nixlore.dev> <571107.patch.380dacd894b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571107#discussion_r4201630657
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nebula/connectivity.nix b/nixos/tests/nebula/connectivity.nix
> @@ -429,141 +453,126 @@ in
> [...]
> +      udp_fails(allowAny, "10.0.100.1")
> +      udp_fails(allowAny, "2001:db8::4")
>        ${allowTrafficBetweenV4 "lighthouse" "allowAny"}
> -      allowAny.wait_until_succeeds("ping -c1 -W1 192.168.1.1", timeout=10)
> -      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.1", timeout=15)
> -      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.4", timeout=15)
> +      # ensure allowToLighthouse reconnects to the lighthouse after the service restarts
> +      udp_succeeds(allowToLighthouse, "10.0.100.1")

This new addition is, according to Muse Spark, because of a race condition where the `allowTrafficBetweenV4` restarts the lighthouse and clears its in-memory map of other nodes while `allowToLighthouse` still has the connection, which isn't re-established until `allowToLighthouse` reconnects to the lighthouse again. It seems to work and I don't think it foils the intention of this paragraph of the test.
