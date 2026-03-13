From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: fix static build
Date: Fri, 13 Mar 2026 23:22:12 +0000
Message-ID: <490949.rc2934181470@nixpkgs.nixlore.dev>
In-Reply-To: <490949.patch.a2931470e81e@nixpkgs.nixlore.dev>
References: <490949@nixpkgs.nixlore.dev> <490949.patch.a2931470e81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490949#discussion_r2934181470
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
> @@ -75,11 +75,15 @@ stdenv.mkDerivation (finalAttrs: {
>          ])
>        )
>      }"
> +    "SKIP_UTILS=${lib.optionalString stdenv.hostPlatform.isMusl "stdbuf"}"

```suggestion
    "SKIP_UTILS=${lib.optionalString stdenv.hostPlatform.isStatic "stdbuf"}"
```

the error with stdbuf is:
> error: cannot produce cdylib for `uu_stdbuf_libstdbuf v0.6.0 (/build/source/src/uu/stdbuf/src/libstdbuf)` as the target `x86_64-unknown-linux-musl` does not support these crate types

the target triple here is noise, it's `cdylib` (dynamic library) that's the key. `pkgsMusl.uutils-coreutils` can actually build the full suite including stdbuf.
