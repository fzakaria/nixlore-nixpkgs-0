From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrun: fix riscv64-linux build
Date: Thu, 06 Aug 2026 07:41:06 +0000
Message-ID: <545448.rc3726849578@nixpkgs.nixlore.dev>
In-Reply-To: <545448.rc3724685915@nixpkgs.nixlore.dev>
References: <545448@nixpkgs.nixlore.dev> <545448.rc3724685915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545448#discussion_r3726849578
X-GitHub-Login: liberodark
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

Hi,

No, `fetchpatch` cannot be used in this case because the patch isn't for this version.
So, I recreated the patch for the `nixpkgs` version.

Best Regards
