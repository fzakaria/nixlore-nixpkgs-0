From: "benjamb" <benjamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.detect-secrets: disable tests for optional dependencies
Date: Thu, 23 Jul 2026 14:52:13 +0000
Message-ID: <544215.rc3639076625@nixpkgs.nixlore.dev>
In-Reply-To: <544215.rc3638331841@nixpkgs.nixlore.dev>
References: <544215@nixpkgs.nixlore.dev> <544215.rc3638331841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544215#discussion_r3639076625
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
> @@ -65,8 +65,21 @@ buildPythonPackage rec {
> [...]
> +  ++ lib.optionals (!withGibberish) [
> +    "test_load_and_output"
> +    "test_quit_if_baseline_is_changed_but_not_staged"
>    ];
>  
> +  disabledTestPaths =
> +    [ ]
> +    ++ lib.optionals (!withGibberish) [

Thanks. I've updated the commit with this change.
