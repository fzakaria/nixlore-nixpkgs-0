From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: 3.2.4 -> 3.6.1
Date: Thu, 04 Sep 2025 08:01:56 +0000
Message-ID: <439262.rc2321199048@nixpkgs.nixlore.dev>
In-Reply-To: <439262.patch.51d4e80ba38e@nixpkgs.nixlore.dev>
References: <439262@nixpkgs.nixlore.dev> <439262.patch.51d4e80ba38e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439262#discussion_r2321199048
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -46,31 +46,52 @@ let
> [...]
> +      "SOCKS_SERVER"
> +    ];
> +    nativeBuildInputs = [ bun ];
> +    dontConfigure = true;
> +    buildPhase = ''
> +      runHook preBuild
> +      bun install --no-progress --frozen-lockfile
> +      runHook postBuild

Could you take a look at the [failed builds](https://github.com/NixOS/nixpkgs/pull/439262/checks?check_run_id=49347364120)?

I think this happens because bun crates those symlinks in the cache directory, which seems to be located under `node_modules/.cache` per default. Other people have solved it like this (that might requires `writableTmpDirAsHomeHook`):

```suggestion
      runHook preBuild

      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)

      bun install --no-progress --frozen-lockfile

      runHook postBuild
```
