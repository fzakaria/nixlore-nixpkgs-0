From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Thu, 07 May 2026 14:42:59 +0000
Message-ID: <505103.rc3202293696@nixpkgs.nixlore.dev>
In-Reply-To: <505103.patch.83ace87bc75e@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev> <505103.patch.83ace87bc75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#discussion_r3202293696
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -106,19 +120,32 @@ in
> [...]
> +
> +                # Some packages produce platform dependent outputs. We do not want to cache those in the global store
> +                export npm_config_side_effects_cache false
> +                export pnpm_config_side_effects_cache false
> +
> +                export npm_config_update_notifier false
> +                export pnpm_config_update_notifier false
> +              else

> pnpm no longer reads npm_config_* environment variables. Use pnpm_config_* environment variables instead (e.g., pnpm_config_registry instead of npm_config_registry).

We shouldn't need `npm_config_*` variables.

```suggestion
              if versionAtLeast "$pnpmVersion" "11"; then
                # pnpm 11 uses a different mechanism to manage package manager versions
                export pnpm_config_pm_on_fail=ignore

                # Some packages produce platform dependent outputs. We do not want to cache those in the global store
                export pnpm_config_side_effects_cache false
                export pnpm_config_update_notifier false
              else
```
