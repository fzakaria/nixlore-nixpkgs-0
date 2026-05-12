From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {apptainer,singularity}: enable __structuredAttrs
Date: Tue, 12 May 2026 02:41:01 +0000
Message-ID: <519043.rc3223370590@nixpkgs.nixlore.dev>
In-Reply-To: <519043.rc3222817005@nixpkgs.nixlore.dev>
References: <519043@nixpkgs.nixlore.dev> <519043.rc3222817005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519043#discussion_r3223370590
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -206,15 +207,10 @@ in
> [...]
>      # set to empty if unset
>      : ''${configureFlags=}
>  
> -    # shellcheck disable=SC2086
> -    $configureScript -V ${version} "''${prefixKey:---prefix=}$prefix" $configureFlags "''${configureFlagsArray[@]}"
> -
> -    # End of the code from pkgs/stdenv/generic/setup.sh configurPhase()
> +    $configureScript -V ${version} "''${prefixKey:---prefix=}$prefix" "''${configureFlags[@]}"

Because we cannot call `buildGoModule`'s configuration manually in `preConfigure`.

For the long-term solution, I  would suggest that each buildflow (including the Make-based one from `$stdenv/setup.sh` and the Go buildong one from `buildGoModule`) provide Bash function for each phases that can be run without invoking the pre/post hooks. See PR #298838 for detail
- #298838
