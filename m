From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Thu, 09 Oct 2025 20:01:41 +0000
Message-ID: <437723.rc2417829763@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2402833634@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2402833634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2417829763
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -0,0 +1,484 @@
> [...]
> +      }),
> +      ...
> +    }:
> +    {
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +
> +      version = finalAttrs.passthru.release.version or "0-unsupported";

Because `release` may be null. The manifest always has a version, but that's not necessarily the package's version.
