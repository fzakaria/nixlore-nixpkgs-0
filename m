From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vship: init at 4.0.2
Date: Sun, 21 Dec 2025 04:33:08 +0000
Message-ID: <472730.rc2637538806@nixpkgs.nixlore.dev>
In-Reply-To: <472730.patch.ff52b63e29b1@nixpkgs.nixlore.dev>
References: <472730@nixpkgs.nixlore.dev> <472730.patch.ff52b63e29b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472730#discussion_r2637538806
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vship/vship.nix b/pkgs/development/libraries/vship/vship.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchFromGitHub,
> +  rocmPackages,
> +  cudaPackages,
> +  autoAddDriverRunpath,
> +  pkg-config,
> +  ffms,
> +  ffmpeg-headless,
> +  nvidia ? false,

I think something like `enableCuda` is better than `nvidia`, as this is more meaningful and less likely to be confused with other packages.

Also, since CUDA and ROCm are two mutually exclusive variant of this library and there is no option for building it without both, maybe using something like an enum to explicitly encode the difference would be better. `nvidia = true` in current implementation probably only implies 'enabling CUDA support', which is not aligned with the actual behavior. But I'm not sure if this is necessary.
