From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sat, 07 Nov 2026 15:42:22 +0000
Message-ID: <552946.rc4502536061@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4502536061
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jellystat.nix b/nixos/tests/jellystat.nix
> @@ -0,0 +1,55 @@
> [...]
> +        ))["token"]
> +
> +    with subtest("authenticated API request succeeds"):
> +        config = json.loads(machine.succeed(
> +            f"curl --fail -s -H 'Authorization: Bearer {token}' "
> +            "http://localhost:3000/api/getconfig"
> +        ))
> +        assert config["APP_USER"] == "admin", f"unexpected config: {config}"

if our login test above succeeded, is this necessary? I want to make sure we're testing nix's configuration/work not the upstream's functionality.
