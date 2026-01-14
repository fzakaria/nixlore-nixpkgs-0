From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datalad, python3Packages.datalad-gooey: disable broken test on python 3.14
Date: Wed, 14 Jan 2026 00:48:31 +0000
Message-ID: <479872.rc2688567510@nixpkgs.nixlore.dev>
In-Reply-To: <479872.rc2688555551@nixpkgs.nixlore.dev>
References: <479872@nixpkgs.nixlore.dev> <479872.rc2688555551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479872#discussion_r2688567510
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
> @@ -218,6 +218,17 @@ buildPythonPackage rec {
> [...]
> +    # AssertionError: `assert 1 == 0` (refcount error)
> +    "test_GitRepo_flyweight"
> +    "test_Dataset_flyweight"
> +    "test_AnnexRepo_flyweight"
> +    # TypeError: cannot pickle '_thread.lock' object
> +    "test_popen_invocation"
> +    # datalad.runner.exception.CommandError: '/python3.14 -i -u -q -']' timed out after 0.5 seconds
> +    "test_asyncio_loop_noninterference1"

If you have a preferred way of testing that, let me know. The fixes so far generally use `pythonAtLeast`.
