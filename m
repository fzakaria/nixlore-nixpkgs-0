From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Mon, 10 Aug 2026 05:38:40 +0000
Message-ID: <550844.rc3746896453@nixpkgs.nixlore.dev>
In-Reply-To: <550844.rc3745100371@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev> <550844.rc3745100371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#discussion_r3746896453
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

https://github.com/PrefectHQ/fastmcp/pull/4796 contains a fix that looks correct to me. The patch applies cleanly to the package, but not to the test file which has moved upstream.

I vendored it since the patch is not merged yet. If you prefer, we can also wait until it gets merged and I'll replace the vendored patch file with a `fetchpatch`.
