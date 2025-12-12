From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Fri, 12 Dec 2025 09:22:56 +0000
Message-ID: <469950.rc2613519506@nixpkgs.nixlore.dev>
In-Reply-To: <469950.patch.1f37f0809175@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.patch.1f37f0809175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2613519506
X-GitHub-Login: doronbehar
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

Why use `-ge 3` and not `== 3`? Maybe the 4th version will be something completely different?
