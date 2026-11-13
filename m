From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Fri, 13 Nov 2026 16:23:18 +0000
Message-ID: <571722.rc4565843200@nixpkgs.nixlore.dev>
In-Reply-To: <571722.patch.e49917a40002@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev> <571722.patch.e49917a40002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#discussion_r4565843200
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skippy-native-runtime/package.nix b/pkgs/by-name/sk/skippy-native-runtime/package.nix
> @@ -0,0 +1,321 @@
> [...]
> +
> +  config,
> +  cudaSupport ? config.cudaSupport,
> +  cudaPackages ? { },
> +  # NCCL for multi-GPU hosts; nixpkgs' NCCL doesn't support Jetsons before Thor.
> +  ncclSupport ? cudaSupport && cudaPackages.nccl.meta.available,
> +  rocmSupport ? config.rocmSupport,
> +  rocmPackages ? { },

```suggestion
  rocmPackages,
```

Similarly, should always be present, no need for a default.
