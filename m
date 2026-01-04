From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.causal-conv1d: 1.5.2 -> 1.5.4, add rocm support
Date: Sun, 04 Jan 2026 07:40:28 +0000
Message-ID: <473094.rc2659476314@nixpkgs.nixlore.dev>
In-Reply-To: <473094.rc2658702555@nixpkgs.nixlore.dev>
References: <473094@nixpkgs.nixlore.dev> <473094.rc2658702555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473094#discussion_r2659476314
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/causal-conv1d/default.nix b/pkgs/development/python-modules/causal-conv1d/default.nix
> @@ -44,26 +49,45 @@ buildPythonPackage rec {
> [...]
>      description = "Causal depthwise conv1d in CUDA with a PyTorch interface";
>      homepage = "https://github.com/Dao-AILab/causal-conv1d";
>      license = lib.licenses.bsd3;
> -    # The package requires CUDA or ROCm, the ROCm build hasn't
> -    # been completed or tested, so broken if not using cuda.
> -    broken = !cudaSupport;
> +    # The package requires CUDA or ROCm
> +    broken = !(cudaSupport || rocmSupport);

Ah, that makes sense, thanks for the info!
