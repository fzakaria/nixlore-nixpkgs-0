From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Sun, 09 Aug 2026 20:15:07 +0000
Message-ID: <550844.rc3745100371@nixpkgs.nixlore.dev>
In-Reply-To: <550844.patch.263283be75d3@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev> <550844.patch.263283be75d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#discussion_r3745100371
X-GitHub-Login: dotlambda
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

Does that error come from test code or the actual package? In the latter case we should set `disabled = pythonAtLeast "3.14"`.
