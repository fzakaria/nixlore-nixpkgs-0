From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: provide GIT_HASH at compile time for codegen in 1.3.0
Date: Fri, 29 Aug 2025 07:36:01 +0000
Message-ID: <435103.rc2309413182@nixpkgs.nixlore.dev>
In-Reply-To: <435103.rc2309409497@nixpkgs.nixlore.dev>
References: <435103@nixpkgs.nixlore.dev> <435103.rc2309409497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435103#discussion_r2309413182
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
> @@ -19,7 +19,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      owner = "clockworklabs";
>      repo = "spacetimedb";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-KslKsTVhc4xz1XMkkk40tqVZnLoL9UuSPvFHvdZ5vrI=";
> +    hash = "sha256-3wuHR/dibB/JdDBxNLdch5Mlqbq/xnm3nWojyaTY9wE=";
> +    # required for build.rs to set GIT_HASH for compile time
> +    leaveDotGit = true;

you can instead of patching build.rs make a mock git
```nix
fakegit = writeShellScriptBin "git" ''
  cat COMMIT
'';
```
