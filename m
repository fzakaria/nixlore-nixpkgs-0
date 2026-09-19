From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Sat, 19 Sep 2026 19:30:35 +0000
Message-ID: <564353.rc4054399289@nixpkgs.nixlore.dev>
In-Reply-To: <564353.rc4053543871@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.rc4053543871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4054399289
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -137,13 +139,56 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    #  AssertionError: env: ‘./scripts/build’: No such file or directory
> +    "tests/test_uv_workflows.py::test_explicit_root_build_keeps_every_public_dependency_source_build_disabled"
> +
> +    # FileNotFoundError: [Errno 2] No such file or directory: '/bin/bash'
> +    "tests/test_uv_workflows.py::test_security_floor_checker_executes_only_authenticated_base"
> +    "tests/test_uv_workflows.py::test_pydantic_v1_uses_separate_locked_environment"
> +    "tests/test_uv_workflows.py::test_build_uses_hashed_locked_build_group"
> +    "tests/test_uv_workflows.py::test_reviewed_root_build_still_runs_with_source_distribution_builds_disabled"

Substituting in the `bash` path uncovered a different problem where some of these tests expect to run the build system itself recursively. (Testing their CI system, it seems.) I trimmed the list and updated the comment.
