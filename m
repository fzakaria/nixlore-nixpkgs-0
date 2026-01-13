From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Tue, 13 Jan 2026 18:38:06 +0000
Message-ID: <470035.rc2687615562@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2687615562
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,350 @@
> [...]
> +  zlib,
> +  wrapCC,
> +  graphviz-nox,
> +  nix-update-script,
> +  rocmPackages ? { },
> +  rocmGpuTargets ? lib.optionalString (rocmPackages != { }) (
> +    builtins.concatStringsSep ";" rocmPackages.clr.gpuTargets
> +  ),

I would recommend actually checking if that option exists in the first place.
```suggestion
  rocmGpuTargets ? lib.optionalString (rocmPackages ? clr.gpuTargets) (
    builtins.concatStringsSep ";" rocmPackages.clr.gpuTargets
  ),
```
