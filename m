From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 17:23:41 +0000
Message-ID: <487046.rc3343143636@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3343143636
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
> @@ -0,0 +1,52 @@
> [...]
> +
> +    local -a pnpmBuildFlagsArray
> +    concatTo pnpmBuildFlagsArray pnpmFlags pnpmBuildFlags
> +
> +
> +    echo
> +    echo "Running"
> +    echo "pnpm run ${pnpmWorkspacesArray[@]/#/--filter} ${pnpmBuildScript:-build} ${pnpmBuildFlagsArray[@]}"

> Argument mixes string and array. Use * or separate argument. 20:20:624 shellcheck SC2145

   `${pnpmWorkspacesArray[@]/#/--filter}` inside a double-quoted string mixes array and string, which causes the first element to absorb the leading string and the last element to absorb    
 the trailing string. Since this is a display-only `echo`, use `[*]` which joins with `IFS`

```suggestion
    echo "pnpm run ${pnpmWorkspacesArray[*]/#/--filter=} ${pnpmBuildScript:-build} ${pnpmBuildFlagsArray[*]}"
```

(read previous comment for equals sign reason)
