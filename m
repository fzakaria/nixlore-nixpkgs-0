From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Thu, 08 Jan 2026 11:10:29 +0000
Message-ID: <477800.rc2671931533@nixpkgs.nixlore.dev>
In-Reply-To: <477800.rc2671077371@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.rc2671077371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2671931533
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

I moved the specialisations to the `machine` node. I think we need multiple ones though since we want to test the behaviour when we switch between them. If you have another way of doing this in mind that can reduce the amount of specialisations, please let me know.
