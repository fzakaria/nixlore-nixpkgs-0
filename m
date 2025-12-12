From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Fri, 12 Dec 2025 11:02:43 +0000
Message-ID: <469950.rc2613818144@nixpkgs.nixlore.dev>
In-Reply-To: <469950.rc2613528935@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.rc2613528935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2613818144
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -90,14 +90,19 @@ in
>  
>              export HOME=$(mktemp -d)
>  
> +            if [[ ${toString fetcherVersion} -ge 3 ]]; then
> +              mkdir $out
> +              storePath=$(mktemp -d)

Done, I hope it's easier to read the diff, let me know if you have other questions :)
