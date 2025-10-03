From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:16:01 +0000
Message-ID: <437723.rc2402898422@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402898422
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend.nix
> @@ -0,0 +1,131 @@
> [...]
> +      exit 1
> +    fi
> +  '';
> +
> +  passthru.updateScript = gitUpdater {
> +    inherit (finalAttrs) pname version;
> +    rev-prefix = "v";
> +  };

Consider moving the passthru tests here instead of keeping them in the `tests` directory so they can be genericized. Can inherit them in tests to make them available all in one place.
