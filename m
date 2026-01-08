From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Thu, 08 Jan 2026 18:45:39 +0000
Message-ID: <477800.rc2673478460@nixpkgs.nixlore.dev>
In-Reply-To: <477800.rc2671077371@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.rc2671077371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2673478460
X-GitHub-Login: jmbaur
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

I was more so talking about how much memory it takes to evaluate every single nixos machine variant with all the specialisations. Each one that is added makes it more painful, but I see now why this is needed for the use case here, you're testing the change of critical packages _between_ switches. The foo/bar/baz naming still doesn't make that super clear, but I guess the keys and values can really be anything, so not much to do there.
