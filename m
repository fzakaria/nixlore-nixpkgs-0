From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sigtools: disable failing test
Date: Wed, 04 Mar 2026 22:03:15 +0000
Message-ID: <496247.rc2886373359@nixpkgs.nixlore.dev>
In-Reply-To: <496247.rc2886354784@nixpkgs.nixlore.dev>
References: <496247@nixpkgs.nixlore.dev> <496247.rc2886354784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496247#discussion_r2886373359
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sigtools/default.nix b/pkgs/development/python-modules/sigtools/default.nix
> @@ -31,6 +33,12 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  unittestFlags = lib.optionals (pythonAtLeast "3.14") [
> +    "-s sigtools/tests"
> +    # python314 only: NameError: name 'o' is not defined
> +    "-k [!RoundTripTests.test_locals]"
> +  ];
> +

Yea I tried but some tests are not executed and I get more failing tests for some reason.
