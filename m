From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Wed, 04 Nov 2026 14:41:56 +0000
Message-ID: <545397.rc4468946547@nixpkgs.nixlore.dev>
In-Reply-To: <545397.patch.8bb2ced1413a@nixpkgs.nixlore.dev>
References: <545397@nixpkgs.nixlore.dev> <545397.patch.8bb2ced1413a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397#discussion_r4468946547
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
> @@ -130,6 +135,18 @@ buildPythonPackage rec {
> [...]
> +    # get_token() through the async context manager `(__aenter__().get_token())`,
> +    # so it gets an unconfigured `AsyncMock` instead of the fixture's JWT --
> +    # upstream test/mock mismatch; the sync equivalent test passes fine.
> +    "test/unit/aio/test_auth_workload_identity_async.py::test_aks_path_plumbs_mi_token_to_api"
> +  ]
> +  # `asyncio.get_event_loop()` no longer implicitly creates a loop outside of a
> +  # running one on 3.14, and this whole file relies on that in its fixtures
> +  ++ lib.optionals (python.pythonAtLeast "3.14") [

```suggestion
  ++ lib.optionals (pythonAtLeast "3.14") [
```

(In case we don't decide to disable all aio tests.)
