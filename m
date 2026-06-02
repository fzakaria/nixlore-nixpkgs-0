From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 15:59:13 +0000
Message-ID: <487046.rc3342616838@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3342616838
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
> @@ -0,0 +1,60 @@
> [...]
> +    echo
> +    echo "Running"
> +    echo "pnpm run ${pnpmWorkspacesArray[@]/#/--filter} ${pnpmBuildScript:-build} ${pnpmBuildFlagsArray[@]}"
> +    echo
> +
> +    if ! pnpm run "${pnpmWorkspacesArray[@]/#/--filter}" "${pnpmBuildScript:-build}" "${pnpmBuildFlagsArray[@]}"; then
> +        echo
> +        echo 'ERROR: `pnpm build` failed'

```suggestion
        echo "ERROR: `pnpm run ${pnpmBuildScript:-build}` failed"
```
