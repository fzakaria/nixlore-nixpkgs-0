From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stockfish: init at 5.2.0
Date: Wed, 15 Oct 2025 18:59:44 +0000
Message-ID: <434628.rc2433642414@nixpkgs.nixlore.dev>
In-Reply-To: <434628.patch.1fda5e9b9d31@nixpkgs.nixlore.dev>
References: <434628@nixpkgs.nixlore.dev> <434628.patch.1fda5e9b9d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434628#discussion_r2433642414
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stockfish/default.nix b/pkgs/development/python-modules/stockfish/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  # Tests require network access and additional setup
> +  doCheck = false;

I couldn't find any network access required in the tests and the only setup seems to be making sure you have stockfish.

It looks like it may not be worth the hassle regardless as changing stockfish versions seems to break the tests anyway: https://github.com/py-stockfish/stockfish/issues/17 but the comment should be accurate
