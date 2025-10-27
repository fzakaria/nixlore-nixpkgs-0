From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Mon, 27 Oct 2025 19:13:52 +0000
Message-ID: <437723.rc2466798098@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.2e0c9f61315c@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.2e0c9f61315c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2466798098
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
> @@ -110,8 +110,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals enableNVML [
>      (runCommand "collect-nvml" { } ''
>        mkdir $out
> -      ln -s ${lib.getDev nvml}/include $out/include
> -      ln -s ${lib.getLib nvml}/lib/stubs $out/lib
> +      ln -s ${lib.getOutput "include" cudaPackages.cuda_nvml_dev}/include $out/include

there's also `getInclude`
