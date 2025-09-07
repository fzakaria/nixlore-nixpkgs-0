From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: have eval.full return the report as displayed in CI
Date: Sun, 07 Sep 2025 11:49:01 +0000
Message-ID: <440895.rc2328649489@nixpkgs.nixlore.dev>
In-Reply-To: <440895.patch.07916fc3fd84@nixpkgs.nixlore.dev>
References: <440895@nixpkgs.nixlore.dev> <440895.patch.07916fc3fd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440895#discussion_r2328649489
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -267,6 +267,8 @@ let
>        chunkSize ? 5000,
>        quickTest ? false,
>        baseline,
> +      # Whether to run the report or not
> +      report ? false,

How about we allow passing a path to the touched-files.json instead - and default to `builtins.toFile "touched-files.json" "[ ]"` for it. We can then always run the `compare` step.

This would allow us to easily run a full compare as well, including looking at the touched files.
