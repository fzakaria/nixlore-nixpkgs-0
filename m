From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pyroscope: init
Date: Sun, 01 Mar 2026 23:23:19 +0000
Message-ID: <434658.rc2869978218@nixpkgs.nixlore.dev>
In-Reply-To: <434658.rc2766372270@nixpkgs.nixlore.dev>
References: <434658@nixpkgs.nixlore.dev> <434658.rc2766372270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434658#discussion_r2869978218
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pyroscope.nix b/nixos/tests/pyroscope.nix
> @@ -0,0 +1,18 @@
> [...]
> +      services.pyroscope.enable = true;
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("pyroscope.service")
> +    machine.wait_for_open_port(4040)
> +    machine.succeed("curl --fail http://localhost:4040/")
> +  '';

I agree that a test is better than no test, expanding it to incorporate data would also be a bit of a mundane task that I don't see too much value in over what the original test provided at least to get this in to nixpkgs.

Keeping true to the authentic nixpkgs experience, maybe if we're lucky we'll get this in before the next release cycle.
