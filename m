From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneMath: init at 0.9
Date: Sat, 27 Jun 2026 07:05:12 +0000
Message-ID: <514640.rc3485517942@nixpkgs.nixlore.dev>
In-Reply-To: <514640.rc3485404294@nixpkgs.nixlore.dev>
References: <514640@nixpkgs.nixlore.dev> <514640.rc3485404294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514640#discussion_r3485517942
X-GitHub-Login: kilyanni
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

Hmm, actually, what about `concatMap`?
