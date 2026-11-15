From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: don't require breaking packages that need versioned libraries
Date: Sun, 15 Nov 2026 19:51:11 +0000
Message-ID: <588679.rc4579950895@nixpkgs.nixlore.dev>
In-Reply-To: <588679.rc4579674775@nixpkgs.nixlore.dev>
References: <588679@nixpkgs.nixlore.dev> <588679.rc4579674775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588679#discussion_r4579950895
X-GitHub-Login: mdaniels5757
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

Indeed, this is possible. But I think this is still strictly better than if the current documentation were followed: every package containing a potential path conflict allowed by this change would just be broken if the existing documentation were followed.
