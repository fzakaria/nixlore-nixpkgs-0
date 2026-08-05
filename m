From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrun: fix riscv64-linux build
Date: Wed, 05 Aug 2026 23:05:32 +0000
Message-ID: <545448.rc3724685915@nixpkgs.nixlore.dev>
In-Reply-To: <545448.patch.49ccd7310b8d@nixpkgs.nixlore.dev>
References: <545448@nixpkgs.nixlore.dev> <545448.patch.49ccd7310b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545448#discussion_r3724685915
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
> @@ -71,6 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
>      rustc
>    ];
>  
> +  # https://github.com/libkrun/libkrun/commit/d4bb6e0
> +  # Fix riscv64 non-TEE memory region setup
> +  # Remove in next release (Not included in 1.19.4)
> +  patches = lib.optional stdenv.hostPlatform.isRiscV64 ./riscv64-non-tee-memory.patch;

```suggestion
  patches = lib.optionals stdenv.hostPlatform.isRiscV64 [
    # https://github.com/libkrun/libkrun/commit/d4bb6e0
    # Fix riscv64 non-TEE memory region setup
    # Remove in next release (Not included in 1.19.4)
    ./riscv64-non-tee-memory.patch
  ];
```
I assume `fetchpatch` doesn't work here.
Can you also link the PR (if any)?
