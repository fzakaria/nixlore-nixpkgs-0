From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sylkserver: init module
Date: Fri, 21 Nov 2025 07:10:26 +0000
Message-ID: <463656.rc2548767597@nixpkgs.nixlore.dev>
In-Reply-To: <463656.patch.b943a178fb6b@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev> <463656.patch.b943a178fb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656#discussion_r2548767597
X-GitHub-Login: Prince213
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

I think we should just remove this as they are not directly related to running the test itself.
