From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Sat, 27 Dec 2025 05:59:50 +0000
Message-ID: <472797.rc2648903484@nixpkgs.nixlore.dev>
In-Reply-To: <472797.rc2648788322@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev> <472797.rc2648788322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797#discussion_r2648903484
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
> @@ -4,25 +4,21 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-oe8RG8E7xcp3ZqdDXYvpOVF3AfeSBFMherHD1YYFE/M=";
> +    rev = "64f37500a195d9c4e01eb3a97199b00515e9fd7a";
> +    hash = "sha256-j6+bzWfYTBMjgJbyd6JQno2eFTUGHYAv8c4x1Ocp878=";
>    };
>  
> -  vendorHash = "sha256-kLQH7mMmBSsS9av+KnnEuBwiH6hzBOSozrn+1X+8774=";
> +  vendorHash = "sha256-Jq6SMnCUvuccEP85x1EEYnafUEeBT+AmqeikFvesMYY=";

> I wonder if other builders do something like this too 🤔 I guess maybe the ones with hashes do? Like the rust builder

Yeah there are some more, this is what `passthru.updateScript = nix-update-script { }` checks in the background to update all the hashes/dependencies of a package: https://github.com/Mic92/nix-update/blob/main/nix_update/eval.nix#L120-L145.

I'd say there are 3 big categories by syntax, the first is a hash attribute on the package like `vendorHash = "sha256-..."` or `cargoHash = "sha256-..."`.

The second is a deps attribute that is assigned to a function call with the hash and other info, for example:
```nix
  offlineCache = fetchYarnDeps {
    yarnLock = finalAttrs.src + "/yarn.lock";
    hash = "sha256-j+BwlmL0ncaccy9qQbzb9GpDRC4KB9MwOR2ISx+vbLE=";
  };
```
or
```nix
  pnpmDeps = fetchPnpmDeps {
    inherit (finalAttrs) pname version src;
    fetcherVersion = 1;
    hash = "sha256-0qoyN46DDdj9vy7qMRGtNrWKZVsBRv22NQBhB7sz1+U=";
  };
```

And the third is having the dependencies in an other format like JSON instead of calculating their hash like `nugetDeps = ./deps.json;`.

By the way, is your srcbot publicly available? Since nixpkgs-review and nix generally doesn't rebuild sources (without `--check`/`--rebuild`), it's not trivial to verify treewides that touch many `src`s. For example at https://github.com/NixOS/nixpkgs/pull/473846 :)
