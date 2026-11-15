From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: don't require breaking packages that need versioned libraries
Date: Sun, 15 Nov 2026 20:45:47 +0000
Message-ID: <588679.rc4580171242@nixpkgs.nixlore.dev>
In-Reply-To: <588679.rc4579674775@nixpkgs.nixlore.dev>
References: <588679@nixpkgs.nixlore.dev> <588679.rc4579674775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588679#discussion_r4580171242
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

I'd argue that, with the existing guidelines, people would at least be nudged either to hold off on the update of the problematic dependency or to fix the reverse dependency (e.g. by fetching an upstream patch if upstream work to support the new version of the problematic dependency is in progress, or by dropping the reverse dependency if it's unmaintained upstream).

Edit: This and my below comment were originally a reply to https://github.com/NixOS/nixpkgs/pull/588679#discussion_r4579933330, which was copied to this thread. But on a refresh, that comment was gone. I'm confused. oO
