From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprof-trace-decoder: init at 0.1.7
Date: Thu, 05 Mar 2026 18:31:27 +0000
Message-ID: <496721.rc2891552683@nixpkgs.nixlore.dev>
In-Reply-To: <496721.patch.144e64eb7d08@nixpkgs.nixlore.dev>
References: <496721@nixpkgs.nixlore.dev> <496721.patch.144e64eb7d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496721#discussion_r2891552683
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix b/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '';
> +
> +  checkPhase =
> +    let
> +      # - Sanitize tests fail because the UBSan runtime (__ubsan_vptr_type_cache) is not available for
> +      #   LD_PRELOAD in the sandbox.
> +      # - Validate tests fail because they depend on execute tests producing output files first, but
> +      #   CTest runs them concurrently without proper ordering.

https://github.com/ROCm/rocm-systems/pull/3800
