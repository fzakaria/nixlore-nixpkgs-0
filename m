From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] generateShellCompletions: init hook
Date: Fri, 23 Oct 2026 20:40:33 +0000
Message-ID: <576489.rc4364042627@nixpkgs.nixlore.dev>
In-Reply-To: <576489.patch.ad4845ec4d7e@nixpkgs.nixlore.dev>
References: <576489@nixpkgs.nixlore.dev> <576489.patch.ad4845ec4d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576489#discussion_r4364042627
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/generateShellCompletions.section.md b/doc/hooks/generateShellCompletions.section.md
> @@ -0,0 +1,86 @@
> [...]
> +
> +:::
> +
> +This runs `foobar completion bash`, `foobar completion fish` and `foobar completion zsh`.
> +It installs each output as the completion script of that shell with [`installShellCompletion`](#installshellfiles-installshellcompletion).
> +
> +Do not guard the call with `stdenv.buildPlatform.canExecute stdenv.hostPlatform`.
> +When the build platform cannot run the programs of the package, as in most cross builds, the hook checks its arguments but installs no completions.

```suggestion
It is not necessary to use `stdenv.buildPlatform.canExecute stdenv.hostPlatform` to check if the program can be run.
If the build platform cannot run the specified program, the hook only checks its arguments.
```
