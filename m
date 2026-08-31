From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Mon, 31 Aug 2026 18:43:18 +0000
Message-ID: <555141.rc3897326317@nixpkgs.nixlore.dev>
In-Reply-To: <555141.patch.9bb7af179673@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.patch.9bb7af179673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3897326317
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/opengist-modular.nix b/nixos/tests/opengist-modular.nix
> @@ -0,0 +1,21 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("opengist.service")
> +    print(machine.execute("systemctl status opengist"))
> +    print(machine.execute("journalctl -u opengist -n 100 --no-pager"))
> +    machine.wait_until_succeeds("curl -s http://localhost:6157", timeout=60)

A slightly more useful test here would be a smoke test, unless opengist already does e2e tests during the building of its package derivation, in which case a curl health check is good enough.

I'm thinking the smoke test should create an account, then login to opengist, create a gist, clone it via ssh as well as http and check that files cloned match.
