From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 13:33:10 +0000
Message-ID: <559588.rc3969023372@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3967460837@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3967460837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3969023372
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netbird-relay.nix b/nixos/tests/netbird-relay.nix
> @@ -0,0 +1,46 @@
> [...]
> +  testScript = ''
> +    # Wait for service to start
> +    relay.start()
> +    relay.wait_for_unit("netbird-relay.service")
> +
> +    # Wait for ports to be open an active
> +    relay.wait_for_open_port(9000)
> +    relay.wait_for_open_port(33080)

Maybe either use curl to ensure the port is reachable or something like [this](https://github.com/coturn/coturn/blob/1986df21e4b4152b5e0216989f649e20ff76aced/README.turnutils#L21) if it is packaged in nix?
