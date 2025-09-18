From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Thu, 18 Sep 2025 20:40:46 +0000
Message-ID: <437723.rc2361140829@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.2e0c9f61315c@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.2e0c9f61315c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2361140829
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
> @@ -113,8 +113,8 @@ stdenv.mkDerivation rec {
>    ++ lib.optionals enableNVML [
>      (runCommand "collect-nvml" { } ''
>        mkdir $out
> -      ln -s ${nvml.dev}/include $out/include
> -      ln -s ${nvml.lib}/lib/stubs $out/lib
> +      ln -s ${lib.getDev nvml}/include $out/include

Side note: `getInclude`
