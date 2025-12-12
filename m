From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Fri, 12 Dec 2025 10:09:17 +0000
Message-ID: <469950.rc2613660680@nixpkgs.nixlore.dev>
In-Reply-To: <469950.rc2613519506@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.rc2613519506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2613660680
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

Because when we introduce a new breaking change to the hash in fetcherVersion 4 (a stupid example: change the file ordering to reverse alphabetical), it should still use the previous changes like using a tarball instead of uncompressed files.
