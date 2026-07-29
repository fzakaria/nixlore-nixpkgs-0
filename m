From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: fix tests broken due to virtualenv update
Date: Wed, 29 Jul 2026 11:06:37 +0000
Message-ID: <546940.rc3673575965@nixpkgs.nixlore.dev>
In-Reply-To: <546940.rc3672528012@nixpkgs.nixlore.dev>
References: <546940@nixpkgs.nixlore.dev> <546940.rc3672528012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546940#discussion_r3673575965
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix
> @@ -34,6 +34,13 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  disabledTests = [
> +    # Fails due to a formatting mismatch caused by the tomlkit 0.15.0 update.
> +    # The new tomlkit version serializes arrays slightly differently (extra commas),
> +    # breaking the exact string match assertion in this test.
> +    "test_non_interactive"
> +  ];

It seems that it is due to a tomlkit issue fixed since the last version: [0.15.1](https://github.com/python-poetry/tomlkit/releases/tag/0.15.1).
> Fix duplicated comma when removing a middle inline table element by @sarathfrancis90 in https://github.com/python-poetry/tomlkit/pull/486
