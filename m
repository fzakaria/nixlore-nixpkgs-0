From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worktrunk: init at 0.29.0
Date: Tue, 10 Mar 2026 18:52:41 +0000
Message-ID: <496607.rc2913783902@nixpkgs.nixlore.dev>
In-Reply-To: <496607.patch.1cf2ec386732@nixpkgs.nixlore.dev>
References: <496607@nixpkgs.nixlore.dev> <496607.patch.1cf2ec386732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496607#discussion_r2913783902
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  checkFlags = [
> +    # Expects to run inside a git repository
> +    "--skip=git::recover::tests::test_current_or_recover_returns_repo_when_cwd_exists"
> +    # Insta snapshot mismatch across git versions
> +    "--skip=git::recover::tests::test_hint_for_repo_suggests_switch"
> +    # Expects `which` on PATH
> +    "--skip=output::commit_generation::tests::test_command_exists_known_command"

I'm curious, which package is it trying to find on `PATH`?
