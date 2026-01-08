From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Thu, 08 Jan 2026 06:42:47 +0000
Message-ID: <477800.rc2671077371@nixpkgs.nixlore.dev>
In-Reply-To: <477800.patch.3408d1a4a96e@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.patch.3408d1a4a96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2671077371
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

Can you move this into a single specialisation under the `machine` node? It's not clear to me why this `other` node exists, it seems like a misc dumping ground. As for moving the inhibitor testing under single specialisation, this test is _extremely_ expensive to evaluate given the large number of specialisations, I would personally like to keep that number lower, even if just to make iterating on it less painful. Also, if possible, can you choose different names for the test's inhibitors themselves? It's not  clear to me reading the assertions in `testScript` what this is supposed to be doing just by the "foo"/"bar"/"baz"/etc.
