From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: don't require breaking packages that need versioned libraries
Date: Sun, 15 Nov 2026 18:39:54 +0000
Message-ID: <588679.rc4579674775@nixpkgs.nixlore.dev>
In-Reply-To: <588679.patch.725c6353d27b@nixpkgs.nixlore.dev>
References: <588679@nixpkgs.nixlore.dev> <588679.patch.725c6353d27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588679#discussion_r4579674775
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

This also (obviously) does not catch out-of-tree usages of either versioned attributes or their reverse dependencies. I could imagine it becoming quite easy (and frustrating) to run into path conflicts depending on how much the usage of versioned Python library attributes would spread within nixpkgs.

Granted, this is also an issue with native Python packaging, but native Python packaging would pick one version within the allowed version range(s) using a resolver, whereas nixpkgs only knows exact versions. So I'm a little afraid this could open the gates to Python dependency hell in nixpkgs.
