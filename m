From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3packages.braintree: 4.41.0 -> 4.43.0
Date: Thu, 21 May 2026 22:01:47 +0000
Message-ID: <520215.rc3284603049@nixpkgs.nixlore.dev>
In-Reply-To: <520215.patch.fab38f96a88a@nixpkgs.nixlore.dev>
References: <520215@nixpkgs.nixlore.dev> <520215.patch.fab38f96a88a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520215#discussion_r3284603049
X-GitHub-Login: thunze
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

Reason why this broke in the first place: pytest 9 changed how overlapping paths passed to `pytest` are interpreted, see https://docs.pytest.org/en/stable/changelog.html#removals-and-backward-incompatible-breaking-changes.

```suggestion
  # Most integration tests require a running Braintree gateway.
  enabledTestPaths = [
    "tests/unit"
    "tests/integration/test_credentials_parser.py"
  ];
```

`enabledTestPaths` should work just fine taking the new pytest 9 behavior into account, no need for a custom `checkPhase`.
