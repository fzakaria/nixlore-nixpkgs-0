From: "tvi" <tvi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reth: 1.9.3 -> 2.11.0
Date: Tue, 24 Nov 2026 07:21:23 +0000
Message-ID: <589681.rc4676720917@nixpkgs.nixlore.dev>
In-Reply-To: <589681.rc4676084279@nixpkgs.nixlore.dev>
References: <589681@nixpkgs.nixlore.dev> <589681.rc4676084279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589681#discussion_r4676720917
X-GitHub-Login: tvi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reth/package.nix b/pkgs/by-name/re/reth/package.nix
> @@ -1,40 +1,66 @@
> [...]
>      zstd
>    ];
>  
> +  env = {
> +    LLVM_SYS_231_PREFIX = "${llvmPackages_23.llvm.dev}";
> +
> +    # The source archive does not contain Git metadata.
> +    VERGEN_GIT_SHA = "0000000000000000000000000000000000000000";

logic is copied from https://github.com/paradigmxyz/reth/blob/v2.11.0/.github/workflows/unit.yml#L15-L20 
its test run, but at least a upstream reference. out of all options this seemed like least bad
