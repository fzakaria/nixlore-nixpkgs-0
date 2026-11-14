From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Sat, 14 Nov 2026 11:11:13 +0000
Message-ID: <571722.rc4573251118@nixpkgs.nixlore.dev>
In-Reply-To: <571722.rc4565954749@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev> <571722.rc4565954749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#discussion_r4573251118
X-GitHub-Login: kleinbem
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

Done: `skippy-native-runtime` now asserts at most one GPU backend, `vulkanSupport` defaults to `false`, and `mesh-llm` bundles only the single matching `skippy-native-runtime` (like `llama-cpp`), cutting the default Linux `mesh-llm` closure from 405.5 MiB (`425235536` B) to 268.3 MiB (`281326432` B).

`passthru.tests.serve` now runs on Linux CPU builds only since GPU bundles require a matching device at startup, and `runtime-vulkan` joins `runtime-rocm` and `runtime-cuda` in `passthru.tests`.
