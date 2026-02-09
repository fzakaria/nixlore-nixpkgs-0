From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets-filetote: 1.3.5 -> 1.3.6, migrate to uv-build
Date: Mon, 09 Feb 2026 18:16:52 +0000
Message-ID: <481370.rc2783937582@nixpkgs.nixlore.dev>
In-Reply-To: <481370.rc2725978627@nixpkgs.nixlore.dev>
References: <481370@nixpkgs.nixlore.dev> <481370.rc2725978627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481370#discussion_r2783937582
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
> @@ -61,26 +61,16 @@ buildPythonPackage rec {
> [...]
> -
> -  disabledTestPaths = [
> -    "tests/test_cli_operation.py"
> -    "tests/test_pruning.py"
> -    "tests/test_version.py"
> -  ];
> +  # Tests fail with ModuleNotFoundError for beetsplug.filetote_dataclasses
> +  # This appears to be a test setup issue. The package builds successfully.

I suspect it's only an issue with the way nixpkgs sets the dependencies up.

You can probably just move the files around in the patch phase.  
I think essentially `rm beetsplug/__init__.py && rename 'beetsplug/([^.]+).py' 'beetsplug/$1/__init__.py'` (pseudo-code)
