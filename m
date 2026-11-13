From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Fri, 13 Nov 2026 16:34:09 +0000
Message-ID: <571722.rc4565954749@nixpkgs.nixlore.dev>
In-Reply-To: <571722.patch.6c8c3134f8b3@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev> <571722.patch.6c8c3134f8b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#discussion_r4565954749
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesh-llm/package.nix b/pkgs/by-name/me/mesh-llm/package.nix
> @@ -0,0 +1,330 @@
> [...]
> +  ++ lib.optionals vulkanSupport [ (runtime { vulkanSupport = true; }) ]
> +  ++ lib.optionals cudaSupport [ (runtime { cudaSupport = true; }) ]
> +  ++ lib.optionals rocmSupport [
> +    (runtime {
> +      rocmSupport = true;
> +      inherit rocmGpuTargets;
> +    })
> +  ];

If all of them have CPU as a backend, I'd recommend instead adding an assert in skippy-native-runtime that at most a single backend is configured (e.g., CUDA and not any of the others, etc.) and then including just the single instance of skippy-native-runtime.
Otherwise, you're paying for two builds -- for example, a build with CPU only, and a build with both CPU and CUDA (which may be much, much more expensive).
