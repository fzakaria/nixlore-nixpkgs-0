From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sat, 07 Nov 2026 15:40:17 +0000
Message-ID: <552946.rc4502528895@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4502528895
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jellystat.nix b/nixos/tests/jellystat.nix
> @@ -0,0 +1,55 @@
> [...]
> +            "curl --fail -s http://localhost:3000/auth/isConfigured"
> +        ))
> +        assert config["state"] == 0, f"unexpected state: {config}"
> +
> +    with subtest("protected API rejects unauthenticated requests"):
> +        machine.succeed(
> +            "test $(curl -s -o /dev/null -w '%{http_code}' http://localhost:3000/api/getconfig) = 401"
> +        )

is this testing our configuration or the functionality of jellystat?
