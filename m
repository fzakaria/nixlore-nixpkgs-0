From: "mishushakov" <mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 10 Aug 2026 17:30:26 +0000
Message-ID: <546306.rc3751845209@nixpkgs.nixlore.dev>
In-Reply-To: <546306.rc3693513260@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.rc3693513260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3751845209
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf-py/default.nix b/pkgs/development/python-modules/protobuf-py/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.1.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "protobuf_py";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-a9CKxNjxZhllu+JoVCnXkENwTN0e5yCnqJYXMxdCJAs=";
> +  };

`e2b-code-interpreter` now fetches from the repo too, so it's four of six on `fetchFromGitHub` and only `protobuf-py`/`protobuf-py-ext` left on `fetchPypi` (no upstream tag for 0.1.1 at all).

It has to be pinned by `rev` rather than `tag` for now, because fixing the tagging pipeline won't retroactively move the existing tag — the same way `@e2b/python-sdk@2.36.0` was the first correct one on the monorepo side and everything before it stayed wrong. `@e2b/code-interpreter-python@2.9.0` resolves to commit `eb70a98`, and the rev I used, `45f181c`, is *exactly one commit ahead* of it (confirmed via the compare API): the `[skip ci] Release new versions` commit, which touches only `python/pyproject.toml`, `python/package.json`, `js/package.json` and drops a changeset. No source changes — so the tree is byte-identical to the 2.9.0 release apart from the version string, which is the whole point. The expression says so, and says to switch back to `tag` once upstream tags after the bump.

That checkout also gets `tests/test_sandbox_url.py` running (6 tests). The rest of the suite needs an API key — including `tests/charts`, which I'd assumed was offline chart-parsing but actually renders the charts inside a real sandbox.
