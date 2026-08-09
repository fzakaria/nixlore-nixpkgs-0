From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Sun, 09 Aug 2026 20:20:39 +0000
Message-ID: <550844.rc3745114925@nixpkgs.nixlore.dev>
In-Reply-To: <550844.rc3745100371@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev> <550844.rc3745100371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#discussion_r3745114925
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -120,11 +124,18 @@ buildPythonPackage (finalAttrs: {
> [...]
> +
>      # RuntimeError: Attempted to exit a cancel scope that isn't the current tasks's current cancel scope
>      "test_stateful_proxy"
>      "test_concurrent_log_requests_no_mixing"
>      "test_multi_proxies_no_mixing"
>    ]
> +  ++ lib.optionals (pythonAtLeast "3.14") [
> +    # KeyError: 'items'

As I understand, the error comes from the actual package, which fails to infer type hints wrapped in a `functools.partial`. Python 3.13 raises a TypeError when inspecting a partially applied function, which `fastmcp` tries to catch, while 3.14 returns `{}` with no error raised.

This is a new-ish feature added a few weeks ago, and I think it likely doesn't affect that many consumers, but I may be wrong.

I filed https://github.com/PrefectHQ/fastmcp/issues/4795 upstream already.
