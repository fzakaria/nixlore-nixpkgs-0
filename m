From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Fri, 12 Dec 2025 10:14:12 +0000
Message-ID: <469950.rc2613674952@nixpkgs.nixlore.dev>
In-Reply-To: <469950.rc2613519506@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.rc2613519506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2613674952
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

Hmm OK. since we have no idea what kind of changes we'd like to introduce in version 4, I guess this doesn't matter enough.
