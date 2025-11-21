From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sylkserver: init module
Date: Fri, 21 Nov 2025 07:17:35 +0000
Message-ID: <463656.rc2548781114@nixpkgs.nixlore.dev>
In-Reply-To: <463656.rc2548767597@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev> <463656.rc2548767597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656#discussion_r2548781114
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sylkserver.nix b/nixos/tests/sylkserver.nix
> @@ -0,0 +1,84 @@
> [...]
> +      machine.start()
> +      machine.wait_for_unit("sylkserver.service")
> +      machine.wait_for_open_port(${toString ports.sip})
> +
> +      machine.succeed("curl -f http://${nodes.machine.networking.primaryIPAddress}:${toString ports.web}")
> +    '';
> +
> +  # for debugging

That may be true, but they were included because they're useful for debugging, so I'd rather we keep it. Other tests already do this, so it's not that odd of a patterns.
