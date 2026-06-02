From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 17:22:24 +0000
Message-ID: <487046.rc3343135732@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3343135732
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
> @@ -0,0 +1,52 @@
> [...]
> +
> +
> +    echo
> +    echo "Running"
> +    echo "pnpm run ${pnpmWorkspacesArray[@]/#/--filter} ${pnpmBuildScript:-build} ${pnpmBuildFlagsArray[@]}"
> +    echo
> +
> +    if ! pnpm run "${pnpmWorkspacesArray[@]/#/--filter}" "${pnpmBuildScript:-build}" "${pnpmBuildFlagsArray[@]}"; then

The pattern `/#/--filter` prepends --filter directly to each element, producing e.g. `--filterws1` instead of `--filter=ws1`. pnpm expects either `--filter=<name>` (one arg with =) or `--filter
 <name>` (two separate args). The equals form matches the config hook's approach (`pnpmInstallFlags+=("--filter=$ws")`). Applies to both the echo line and the actual pnpm invocation.
```suggestion
    if ! pnpm run "${pnpmWorkspacesArray[@]/#/--filter=}" "${pnpmBuildScript:-build}" "${pnpmBuildFlagsArray[@]}"; then
```
