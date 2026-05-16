From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: fix darwin build
Date: Sat, 16 May 2026 12:45:54 +0000
Message-ID: <520895.rc3252814768@nixpkgs.nixlore.dev>
In-Reply-To: <520895.r4303651662@nixpkgs.nixlore.dev>
References: <520895@nixpkgs.nixlore.dev> <520895.r4303651662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520895#discussion_r3252814768
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-town/package.nix b/pkgs/by-name/gi/git-town/package.nix
> @@ -56,11 +56,12 @@ buildGoModule rec {
> [...]
> +        # "TestGodog"
>          "TestMockingRunner/MockCommand"
>          "TestMockingRunner/MockCommitMessage"
> -        "TestMockingRunner/QueryWith"
> -        "TestTestCommands/CreateChildFeatureBranch"
> +        # "TestMockingRunner/QueryWith"
> +        # "TestTestCommands/CreateChildFeatureBranch"
> +        "TestFrontendRunner_RetryOnIndexLock"

The commented-out entries inside `skippedTests` make it unclear whether these tests are intentionally enabled again or should remain skipped. Removing the commented lines (or adding a short comment explaining why they are kept as references) would make the intent clearer and avoid accumulating dead list entries.
