From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 22:10:25 +0000
Message-ID: <428733.rc2237949282@nixpkgs.nixlore.dev>
In-Reply-To: <428733.rc2237126687@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev> <428733.rc2237126687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#discussion_r2237949282
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -64,16 +70,22 @@ buildPythonPackage rec {
> [...]
>      # AssertionError: assert 'INFO' == 'DEBUG'
>      "test_temporary_settings"
>    ];
>  
> -  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
> +  disabledTestPaths = [
> +    "tests/client/test_stdio.py"
> +    "tests/utilities/test_mcp_config.py"

I'm also not sure if this is a Darwin-only problem. I don't have access to a Linux box currently to test on, sorry.
