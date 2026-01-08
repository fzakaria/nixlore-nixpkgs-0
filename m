From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Thu, 08 Jan 2026 13:49:37 +0000
Message-ID: <477800.rc2672435973@nixpkgs.nixlore.dev>
In-Reply-To: <477800.rc2671077371@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.rc2671077371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2672435973
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -656,12 +656,35 @@ in
> [...]
> +          quz = "boz";
> +        };
> +
> +        inhibitor3.configuration.system.switch.inhibitors = lib.mkForce {
> +          foo = "bar";
> +          qux = "baz";
> +        };
> +      };

Also, the test takes exactly one minute to evaluate on my zen4 laptop, so I don't think it's that bad.
Eval times improved a lot when we switched the test over to use `runTest`.
