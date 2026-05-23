From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3packages.braintree: 4.41.0 -> 4.43.0
Date: Sat, 23 May 2026 21:08:50 +0000
Message-ID: <520215.rc3293484690@nixpkgs.nixlore.dev>
In-Reply-To: <520215.rc3284603049@nixpkgs.nixlore.dev>
References: <520215@nixpkgs.nixlore.dev> <520215.rc3284603049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520215#discussion_r3293484690
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/braintree/default.nix b/pkgs/development/python-modules/braintree/default.nix
> @@ -27,17 +31,21 @@ buildPythonPackage rec {
> [...]
> +  disabledTestPaths = [ "tests/integration" ];
> +
> +  # However, we should still run test_credentials_parser.py.
> +  checkPhase = ''
> +    runHook preCheck
> +    pytest tests/unit tests/integration/test_credentials_parser.py
> +    runHook postCheck
> +  '';

yeah that is a way cleaner approach thank u
