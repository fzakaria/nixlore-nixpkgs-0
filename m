From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: fix darwin build
Date: Sat, 16 May 2026 12:45:53 +0000
Message-ID: <520895.rc3252814753@nixpkgs.nixlore.dev>
In-Reply-To: <520895.r4303651662@nixpkgs.nixlore.dev>
References: <520895@nixpkgs.nixlore.dev> <520895.r4303651662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520895#discussion_r3252814753
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-town/package.nix b/pkgs/by-name/gi/git-town/package.nix
> @@ -56,11 +56,12 @@ buildGoModule rec {
> [...]
> -        "TestGodog"
> +        # "TestGodog"
>          "TestMockingRunner/MockCommand"
>          "TestMockingRunner/MockCommitMessage"
> -        "TestMockingRunner/QueryWith"
> -        "TestTestCommands/CreateChildFeatureBranch"
> +        # "TestMockingRunner/QueryWith"
> +        # "TestTestCommands/CreateChildFeatureBranch"

`TestFrontendRunner_RetryOnIndexLock` is now skipped unconditionally. Since this PR is specifically about fixing the Darwin build, consider only skipping this test on Darwin (e.g., via `lib.optionals stdenv.isDarwin`) to avoid reducing test coverage on Linux if the failure is platform-specific.
