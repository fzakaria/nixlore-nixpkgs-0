From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbt-postgres: 1.9.0 -> 1.11.0
Date: Sun, 15 Nov 2026 13:10:18 +0000
Message-ID: <585143.rc4578519060@nixpkgs.nixlore.dev>
In-Reply-To: <585143.rc4570226674@nixpkgs.nixlore.dev>
References: <585143@nixpkgs.nixlore.dev> <585143.rc4570226674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585143#discussion_r4578519060
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt-postgres/default.nix b/pkgs/development/python-modules/dbt-postgres/default.nix
> @@ -34,14 +46,23 @@ buildPythonPackage rec {
> [...]
> +    pytestCheckHook
> +    pytest-dotenv
> +    pytest-mock
> +    pytest-xdist
> +  ];
> +
> +  enabledTestPaths = [
> +    "tests/unit" # other tests require running postgres

yeah, that is excessive :/
perhaps filter the tests down to a small sanity check?
