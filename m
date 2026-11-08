From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sun, 08 Nov 2026 06:28:37 +0000
Message-ID: <552946.rc4505291172@nixpkgs.nixlore.dev>
In-Reply-To: <552946.rc4502536061@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.rc4502536061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4505291172
X-GitHub-Login: Mistyttm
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

this is just ensuring the package is still functional, as I said earlier, I want to catch package changes fast and the tests help, so folding the module and just general functional tests into one is useful for at the very least, myself
