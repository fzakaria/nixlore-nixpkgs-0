From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Thu, 21 May 2026 16:58:39 +0000
Message-ID: <522703.rc3282935807@nixpkgs.nixlore.dev>
In-Reply-To: <522703.patch.f2ba699f37b4@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev> <522703.patch.f2ba699f37b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#discussion_r3282935807
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -172,6 +175,13 @@ in
>  
>                if [ -f "$storePath/v11/index.db" ]; then
>                  pnpm-fixup-state-db "$storePath/v11";
> +                # Dump the SQLite database to a SQL text file for reproducibility.
> +                # SQLite's binary format is non-deterministic (version-valid-for number, etc),
> +                # so we store the logical contents as SQL statements and reconstruct during build.
> +                if [[ ${toString fetcherVersion} -gt 3 ]]; then

We used `-ge` for version checks in this file, for consistency:

```suggestion
                if [[ ${toString fetcherVersion} -ge 4 ]]; then
```
