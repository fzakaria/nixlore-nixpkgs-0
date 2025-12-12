From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Fri, 12 Dec 2025 10:25:45 +0000
Message-ID: <469950.rc2613709473@nixpkgs.nixlore.dev>
In-Reply-To: <469950.rc2613528935@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.rc2613528935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2613709473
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

Sorry for the confusion, the last commit is basically a fixup for the first commit, I was going to squash them but thought it's easier to review for someone who already saw the previous changes, I'll squash them soon.
Previously everything wrote directly to `$out`, so to keep this behaviour, I'm setting `storePath=$out` for versions 1 and 2. Note: `storePath` refers to the pnpm store path, not to nix store path, I initially called it `pnpmStore`, but then I realized other code like `serve.nix` or `pnpm-config-hook.sh` uses `storePath`/`STORE_PATH`.
