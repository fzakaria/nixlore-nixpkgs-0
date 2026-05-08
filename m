From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odp-dpdk: fix build with intel-ipsec-mb and gcc 15
Date: Fri, 08 May 2026 17:31:48 +0000
Message-ID: <518036.rc3210308843@nixpkgs.nixlore.dev>
In-Reply-To: <518036.rc3210250652@nixpkgs.nixlore.dev>
References: <518036@nixpkgs.nixlore.dev> <518036.rc3210250652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518036#discussion_r3210308843
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odp-dpdk/package.nix b/pkgs/by-name/od/odp-dpdk/package.nix
> @@ -44,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>          ./dpdk_25.03.patch
>        ];
>      })
> +    intel-ipsec-mb

It's a link error. `DPDK`'s `.pc` file pulls `-lIPSec_MB` into `odp-dpdk`'s link line, so without `intel-ipsec-mb` in `buildInputs`, `ld` can't find it and the build fails.

```
 >   CCLD     ../../lib/libodp-dpdk.la
 > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
 > /nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: cannot find -lIPSec_MB: No such file or directory
 > collect2: error: ld returned 1 exit status
 > make[2]: *** [Makefile:1852: ../../lib/libodp-dpdk.la] Error 1
```

I dun know if this is pre-existing or not but it get fixed here in this pr.
