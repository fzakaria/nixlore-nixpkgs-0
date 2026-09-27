From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: Use `finalAttrs` pattern, fix `meta.changelog`
Date: Sun, 27 Sep 2026 21:55:01 +0000
Message-ID: <510073.rc4117134076@nixpkgs.nixlore.dev>
In-Reply-To: <510073.patch.06feda856c19@nixpkgs.nixlore.dev>
References: <510073@nixpkgs.nixlore.dev> <510073.patch.06feda856c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510073#discussion_r4117134076
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
> @@ -24,9 +30,73 @@ buildPythonPackage rec {
> [...]
> +    # These are the shared bzr/git "repo kind" tests that `tests/conftest.py`
> +    # pulls in from `buildstream._testing._sourcetests` via
> +    # `sourcetests_collection_hook`. Their datafiles fixtures are project
> +    # templates bundled inside the already-installed (and therefore
> +    # read-only, per the Nix store) `buildstream` package; `pytest-datafiles`
> +    # copies them with `shutil.copytree`/`copy`, which preserve the
> +    # source's (missing) write bit, so code that writes into the copy (e.g.
> +    # `add_plugins_conf`'s atomic yaml dump) fails with `PermissionError`.

This list of disabled tests seems unmaintainable
