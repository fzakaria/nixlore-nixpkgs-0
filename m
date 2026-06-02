From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 17:51:38 +0000
Message-ID: <487046.rc3343308424@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc3343143636@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc3343143636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3343308424
X-GitHub-Login: RossSmyth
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

I don't quite understand the difference, but if shellcheck says it, it's probably a good change.
