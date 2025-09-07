From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 17:12:14 +0000
Message-ID: <440273.rc2328769436@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2328636412@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2328636412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328769436
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
> @@ -25,114 +25,91 @@
> [...]
>  
> -    outputs = [ "out" ] ++ lib.optionals (lib.versionAtLeast release_version "14") [ "dev" ];
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
>  
> -    patchFlags = if lib.versionOlder release_version "14" then [ "-p2" ] else null;

Yes; will fix. I forgot that even `null` is not special here. (I guess it becomes the empty string?)
