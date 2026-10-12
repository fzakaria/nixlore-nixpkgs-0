From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snowflake-connector-python: unbreak python3.14
Date: Mon, 12 Oct 2026 20:33:13 +0000
Message-ID: <573290.rc4252086035@nixpkgs.nixlore.dev>
In-Reply-To: <573290.patch.9b8ed72c6117@nixpkgs.nixlore.dev>
References: <573290@nixpkgs.nixlore.dev> <573290.patch.9b8ed72c6117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573290#discussion_r4252086035
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
> @@ -120,7 +120,7 @@ buildPythonPackage rec {
>      "test/unit/aio/test_oauth_token_async.py"
>      "test/unit/aio/test_proxies_async.py"
>      # aio tests that connect to the internet
> -    "test/unit/aio/test_connection_async_unit.py::test_invalid_backoff_policy"
> +    "test/unit/aio/test_connection_async_unit.py"

From what I can tell, the errors raised in this file don't have anything to do with connecting to the internet. Instead, the error is specific to Python 3.14 (see the behavior changes of `asyncio.get_event_loop` in https://docs.python.org/3/whatsnew/3.14.html#id10) and that function is called from a non-test file. Are you positive that this is not a legitimate test failure?

I'm skeptical of that because only version 4.4.0 officially added Python 3.14 support: https://github.com/snowflakedb/snowflake-connector-python/releases/tag/v4.4.0. There's also an existing PR to carry out the necessary update: https://github.com/NixOS/nixpkgs/pull/545397. Presumably, that also fixes the test failures. Please, before opening PRs, take the time to search for existing PRs for a package.
