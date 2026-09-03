From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvapich: add rocm and cuda support
Date: Thu, 03 Sep 2026 08:27:50 +0000
Message-ID: <558805.rc3922578588@nixpkgs.nixlore.dev>
In-Reply-To: <558805.patch.2ba77e1f3c7e@nixpkgs.nixlore.dev>
References: <558805@nixpkgs.nixlore.dev> <558805.patch.2ba77e1f3c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558805#discussion_r3922578588
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvapich/package.nix b/pkgs/by-name/mv/mvapich/package.nix
> @@ -83,8 +106,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "--with-cuda-lib=${lib.getLib cudaPackages.cuda_cudart}/lib"
> +  ]
> +  ++ lib.optionals rocmSupport [
> +    "--with-hip=${rocmPackages.clr}"
>    ];
>  
> +  env.LDFLAGS = toString (
> +    lib.optionals cudaSupport [

Just use `lib.optionalString` here?
