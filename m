From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typespec: 1.4.0 -> 1.5.0
Date: Thu, 30 Oct 2025 08:24:42 +0000
Message-ID: <450209.rc2476828619@nixpkgs.nixlore.dev>
In-Reply-To: <450209.patch.ee99e0688fdb@nixpkgs.nixlore.dev>
References: <450209@nixpkgs.nixlore.dev> <450209.patch.ee99e0688fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450209#discussion_r2476828619
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
> @@ -39,14 +39,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        postPatch
>        ;
>      fetcherVersion = 1;
> -    hash = "sha256-/Y7KhdNeyUV2CQQWjhYBDDT24oE6UdBO6HTweUUaNqc=";
> +    hash = "sha256-5q8tYiY2lhuyfD0Dy/WspY20Tdsqzo9gCSjLK8OoNvM=";

**question**:

I'm seeing hash mismatches on GitHub-hosted Linux runners, similar to the trouble with the `podman-desktop` package.
Would setting `fetcherVersion = 2;` and regenerating the hash make the result stable?

ref: https://github.com/NixOS/nixpkgs/pull/422975
```
error: hash mismatch in fixed-output derivation '/nix/store/xiyj3c51a0c1whdswiam6zm2p4zkfdzj-typespec-pnpm-deps.drv':
         specified: sha256-5q8tYiY2lhuyfD0Dy/WspY20Tdsqzo9gCSjLK8OoNvM=
            got:    sha256-LksDKCSMzg8Vfo0ii6j8tZiouHQHpY54xjQMo11Gsd8=
error: Cannot build '/nix/store/bzv9526cgb5wbiidmgjml0rp5bnkg3qf-typespec-1.5.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/plc46vmcmqbv4rkx929nvrdbzvpiwsl8-typespec-1.5.0
error: Cannot build '/nix/store/j2wmld7s1l2gjdv6skqni03350cwsv6j-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kbmffqyqw8ab0haczr5m74sh9xyqz5sr-review-shell
1 package failed to build:
typespec
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450209`
Commit: `c18f6edf113b5f94c0c719f0b54a693f1a37555c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- typespec

---
### `aarch64-linux`

  :x: 1 package failed to build:

- typespec

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- typespec

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- typespec
