From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sun, 09 Aug 2026 15:18:09 +0000
Message-ID: <545516.rc3744257632@nixpkgs.nixlore.dev>
In-Reply-To: <545516.patch.54167f253c3a@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev> <545516.patch.54167f253c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#discussion_r3744257632
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh
> @@ -98,10 +95,9 @@ run_require_checks() {
> [...]
>              echo "Attempting to require module: $name"
>              if @nvimBinary@ -es --headless -n -u NONE -i NONE --clean -V1 \
> -                --cmd "set rtp+=${deps// /,}" \
> -                --cmd "set rtp+=${nativeCheckInputs// /,}" \
> -                --cmd "set rtp+=${checkInputs// /,}" \
> +                --cmd "set packpath^=${nvimRequireCheckPackPath:?}" \
>                  "${luaPathArgs[@]}" \
> +                --cmd "packloadall" \

issue (non-blocking): preserve standalone setup-hook compatibility

`vimUtils.neovimRequireCheckHook` remains exported, but direct users now fail with `nvimRequireCheckPackPath: parameter null or not set`. This keeps the new packpath behavior when configured and falls back to the previous runtimepath contract otherwise; Lua paths stay configured before `packloadall`.

```suggestion
            local -a dependencyPathArgs=()
            local -a dependencyLoadArgs=()

            if [ -n "${nvimRequireCheckPackPath:-}" ]; then
                dependencyPathArgs=(--cmd "set packpath^=$nvimRequireCheckPackPath")
                dependencyLoadArgs=(--cmd "packloadall")
            else
                local deps="${dependencies[*]}"
                local nativeCheckInputs="${nativeBuildInputs[*]}"
                local checkInputs="${buildInputs[*]}"
                dependencyPathArgs=(
                    --cmd "set rtp+=${deps// /,}"
                    --cmd "set rtp+=${nativeCheckInputs// /,}"
                    --cmd "set rtp+=${checkInputs// /,}"
                )
            fi

            if @nvimBinary@ -es --headless -n -u NONE -i NONE --clean -V1 \
                "${dependencyPathArgs[@]}" \
                "${luaPathArgs[@]}" \
                "${dependencyLoadArgs[@]}" \
```
