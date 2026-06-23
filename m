From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-lxml: 2026.01.01 -> 2026.02.16, add dependency
Date: Tue, 23 Jun 2026 19:00:25 +0000
Message-ID: <507572.rc3462215457@nixpkgs.nixlore.dev>
In-Reply-To: <507572.rc3462135770@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev> <507572.rc3462135770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572#discussion_r3462215457
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-revealtype-injector/default.nix b/pkgs/development/python-modules/pytest-revealtype-injector/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  dependencies = [
> +    pytest
> +    schema
> +    typeguard
> +    typing-extensions
> +  ];
> +
> +  # Upstream tests require external type checker binaries (mypy/pyright/pyrefly/ty)

I tried, but the tests were still failing, at least for ty.

Let me try it again, at least I can dig a bit further to see which tests are failing with which type checkers. In general, I think these type checking tests are are a good things as they might catch issues that may otherwise only surface at runtime, but getting them to work with relaxed package dependencies/versions is sometimes quite hard.
