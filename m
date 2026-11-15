From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: don't require breaking packages that need versioned libraries
Date: Sun, 15 Nov 2026 18:18:28 +0000
Message-ID: <588679.rc4579600674@nixpkgs.nixlore.dev>
In-Reply-To: <588679.patch.725c6353d27b@nixpkgs.nixlore.dev>
References: <588679@nixpkgs.nixlore.dev> <588679.patch.725c6353d27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588679#discussion_r4579600674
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

Python dependencies are propagated, so for this to be effective, the requirement to run nixpkgs-review would probably have to be extended to all libraries adding that "client library" to its `dependencies`, including those with unversioned attributes. I'm not sure how, if at all, this could be communicated effectively.
