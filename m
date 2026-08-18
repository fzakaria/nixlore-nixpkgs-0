From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Tue, 18 Aug 2026 07:20:35 +0000
Message-ID: <545516.rc3801862610@nixpkgs.nixlore.dev>
In-Reply-To: <545516.patch.54167f253c3a@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev> <545516.patch.54167f253c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#discussion_r3801862610
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh
> @@ -60,9 +60,23 @@ run_require_checks() {
> [...]
> +
> +    local -a dependencyPathArgs=()
> +    local -a dependencyLoadArgs=()
> +
> +    if [ -n "${nvimRequireCheckPackPath:-}" ]; then
> +        dependencyPathArgs=(--cmd "set packpath^=$nvimRequireCheckPackPath")
> +        dependencyLoadArgs=(--cmd "packloadall")
> +    else

I think we can just keep one codepath for simplicity.
Aka we always create a `nvimRequireCheckPackPath` so we can get rid of the `if` and the `else` part.
