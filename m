From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {apptainer,singularity}: enable __structuredAttrs
Date: Mon, 11 May 2026 23:44:46 +0000
Message-ID: <519043.rc3222817005@nixpkgs.nixlore.dev>
In-Reply-To: <519043.patch.d4f0bfbdc57a@nixpkgs.nixlore.dev>
References: <519043@nixpkgs.nixlore.dev> <519043.patch.d4f0bfbdc57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519043#discussion_r3222817005
X-GitHub-Login: NickCao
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

Huh reading this again, why are we calling configureScript ourselves in postConfigure?
