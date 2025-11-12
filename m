From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unified-memory-framework: init at 1.0.3
Date: Wed, 12 Nov 2025 19:20:36 +0000
Message-ID: <447643.rc2519509427@nixpkgs.nixlore.dev>
In-Reply-To: <447643.patch.1346c490888b@nixpkgs.nixlore.dev>
References: <447643@nixpkgs.nixlore.dev> <447643.patch.1346c490888b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447643#discussion_r2519509427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    (lib.cmakeBool "UMF_BUILD_TESTS" finalAttrs.doCheck)
> +    # We won't be able to run these inside the sandbox, so no use in building them
> +    (lib.cmakeBool "UMF_BUILD_GPU_TESTS" false)
> +    (lib.cmakeBool "UMF_BUILD_BENCHMARKS" false)
> +    (lib.cmakeBool "UMF_BUILD_EXAMPLES" false)
> +    (lib.cmakeBool "UMF_BUILD_GPU_EXAMPLES" false)
> +  ]
> +  ++ lib.optional useJemalloc [

```suggestion
  ++ lib.optionals useJemalloc [
```
