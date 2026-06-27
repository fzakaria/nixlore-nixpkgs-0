From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneMath: init at 0.9
Date: Sat, 27 Jun 2026 06:05:41 +0000
Message-ID: <514640.rc3485404294@nixpkgs.nixlore.dev>
In-Reply-To: <514640.patch.a27bda6f6212@nixpkgs.nixlore.dev>
References: <514640@nixpkgs.nixlore.dev> <514640.patch.a27bda6f6212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514640#discussion_r3485404294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneMath/package.nix b/pkgs/by-name/on/oneMath/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    gpuTuningTarget = "INTEL_GPU";
> +  };
> +
> +  cudatoolkit_joined = symlinkJoin {
> +    name = "cuda-toolkit-joined";
> +    paths =
> +      with cudaPackages;
> +      lib.flatten [

We should probably use foldl here instead
