From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: have eval.full return the report as displayed in CI
Date: Sun, 07 Sep 2025 12:35:59 +0000
Message-ID: <440895.rc2328666311@nixpkgs.nixlore.dev>
In-Reply-To: <440895.rc2328665790@nixpkgs.nixlore.dev>
References: <440895@nixpkgs.nixlore.dev> <440895.rc2328665790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440895#discussion_r2328666311
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -267,6 +267,13 @@ let
> [...]
>        baseline,
> +      # Whether to run the report or not
> +      report ? false,
> +      # If the report is generated, which maintainer should be considered the author?
> +      # Defaults to nixpkgs-ci which is not a maintainer and skips the check.
> +      githubAuthorId ? "nixpkgs-ci",
> +      # If the report is generated, what files have been touched? Defaults to none.
> +      touchedFilesJson ? builtins.toFile "touched-files.json" "[ ]",

Oh, and just always run the thing?
