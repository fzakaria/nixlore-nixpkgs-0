From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Sun, 09 Aug 2026 20:24:28 +0000
Message-ID: <550844.rc3745125356@nixpkgs.nixlore.dev>
In-Reply-To: <550844.rc3745100371@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev> <550844.rc3745100371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#discussion_r3745125356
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

In any case, I'd like to avoid disabling this library on Python 3.14. I'd rather contribute a patch upstream + wait for a release or apply/vendor it to nixpkgs once merged.
