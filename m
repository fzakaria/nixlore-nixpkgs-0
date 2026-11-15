From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: don't require breaking packages that need versioned libraries
Date: Sun, 15 Nov 2026 20:41:19 +0000
Message-ID: <588679.rc4580156258@nixpkgs.nixlore.dev>
In-Reply-To: <588679.rc4579600674@nixpkgs.nixlore.dev>
References: <588679@nixpkgs.nixlore.dev> <588679.rc4579600674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588679#discussion_r4580156258
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2241,9 +2241,9 @@ The following rules are desired to be respected:
> [...]
>    If it fails to build on some Python versions, consider disabling them by setting `disable = pythonAtLeast "3.x"` along with a comment.
>  * The two parameters, `pyproject` and `build-system` are set to avoid the legacy setuptools/distutils build.
> -* Only unversioned attributes (e.g. `pydantic`, but not `pydantic_1`) can be included in `dependencies`,
> -  since due to `PYTHONPATH` limitations we can only ever support a single version for libraries
> -  without running into duplicate module name conflicts.
> +* Due to `PYTHONPATH` limitations, we can only ever support a single version for libraries for each package without running into duplicate module name conflicts.
> +  Therefore, if possible without breaking the client library, only unversioned attributes (e.g. `pydantic`, but not `pydantic_1`) should be included in its `dependencies`.
> +  If this is not possible, all reverse-dependencies of the client library must be checked (e.g. with nixpkgs-review) to ensure that the [`pythonCatchConflictsHook`](#setup-hooks) finds no issues.

I might have misread

> If this is not possible, all reverse-dependencies of the client library must be checked (e.g. with nixpkgs-review)

Is this sentence supposed to mean

1. You must run `nixpkgs-review` (or whatever other check) whenever adding a versioned attribute to `dependencies` of a library, or
2. You must run `nixpkgs-review` (or whatever other check) whenever adding any attribute _that itself has a direct or transitive dependency on a versioned attribute_ to `dependencies` of a library 

I previously assumed 1. But requirement 2 would be necessary to catch path conflicts within nixpkgs because an unversioned dependency may itself have a dependency on a versioned attribute and dependencies propagate. At the same time, requirement 2 would be much harder to check if it applies to a contribution because that wouldn't be apparent from the diff.

To illustrate why requirement 2 would be necessary to catch path conflicts within nixpkgs, here's an example that already breaks today (d4a0d6baf1115a52a76ea263d1a5796487ff2f1f):

- Try to add the `aresponses` Python library (unversioned!) to `dependencies` of `python3Packages.ollama`
- Try to build `python3Packages.ollama`
- This will work fine! But if we don't run nixpkgs-review now, we won't catch the following:
- We just broke `python3Packages.llama-index-embeddings-ollama` (and with it all its reverse dependencies)!
- Why? `aresponses` has `pytest-asyncio_0` in its closure. `llama-index-embeddings-ollama` has `pytest-asyncio` in its closure.

Good that both `aresponses` and `pytest-asyncio` are typically only added to `nativeCheckInputs` / `checkInputs`. But you see how this could become a mess really quickly.
