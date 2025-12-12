From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Fri, 12 Dec 2025 10:30:15 +0000
Message-ID: <469950.rc2613723141@nixpkgs.nixlore.dev>
In-Reply-To: <469950.rc2613519506@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.rc2613519506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2613723141
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/serve.nix b/pkgs/development/tools/pnpm/fetch-deps/serve.nix
> @@ -22,7 +27,12 @@ writeShellApplication {
>  
>      echo "Copying pnpm store '${pnpmDeps}' to temporary store..."
>  
> -    cp -Tr "${pnpmDeps}" "$storePath"
> +    if [[ $fetcherVersion -ge 3 ]]; then

Most likely version 4 changes will do something unrelated to creating a tarball, just in case it *reverts* the version 3 changes, we can use `==`. If we used `==` now, then most likely we'd need to add an extra check for every version like `[[ $fetcherVersion == 3 || $fetcherVersion == 4 || ... ]]`.

Other changes are also done like this: https://github.com/gepbird/nixpkgs/blob/8b6ac049a6612738d12192b889bfe7de213f96ec/pkgs/development/tools/pnpm/fetch-deps/default.nix#L151

Also there's a check at the beginning, whether the user has passed in a supported version, so currently it is not possible to call `fetchDeps` with e.g. `fetcherVersion = 4`.
