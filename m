From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets-filetote: 1.3.5 -> 1.3.6, migrate to uv-build
Date: Mon, 09 Feb 2026 02:29:45 +0000
Message-ID: <481370.rc2780324251@nixpkgs.nixlore.dev>
In-Reply-To: <481370.rc2725978627@nixpkgs.nixlore.dev>
References: <481370@nixpkgs.nixlore.dev> <481370.rc2725978627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481370#discussion_r2780324251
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

I tested this PR locally and I think there's an actual issue: with this plugin installed, beets no longer finds any other plugins... which seems likely related to the mentioned "ModuleNotFoundError".

I tested installing another plugin via the same method and it worked (beetcamp). So something is wrong here.

Edit: I think it working or not will depend on the order the plugins are installed in. The generated beets wrapper calls `site.addsitedir` for each plugin (and all python dependencies). If filetote is last it breaks.
Comparing the site-packages of beetcamp and filetote, I see something weird for filetote:
`/nix/store/874q3kwa6shvp9gd9a9qzs6jyvnzlh4n-python3.13-beetcamp-0.23.0/lib/python3.13/site-packages/beetsplug/bandcamp/__init__.py` vs `/nix/store/vv4yp8iq8z06h4mg0wngm0i6130vqig5-python3.13-beets-filetote-1.1.1/lib/python3.13/site-packages/beetsplug/__init__.py`.
So the filetote plugin is mistakenly overriding the whole `beetsplug` python package.
I haven't checked if it's a nixpkgs or upstream issue.
