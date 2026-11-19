From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Thu, 19 Nov 2026 06:21:07 +0000
Message-ID: <571722.rc4625070422@nixpkgs.nixlore.dev>
In-Reply-To: <571722.patch.6c8c3134f8b3@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev> <571722.patch.6c8c3134f8b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#discussion_r4625070422
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesh-llm/package.nix b/pkgs/by-name/me/mesh-llm/package.nix
> @@ -0,0 +1,370 @@
> [...]
> +  runtime = skippy-native-runtime.override {
> +    inherit
> +      cudaSupport
> +      rocmSupport
> +      vulkanSupport
> +      rocmGpuTargets
> +      ;
> +  };

Nit: I think trying to pass/thread these through is an anti-pattern, as these support options should be done globally to ensure consistency across the instance of Nixpkgs (so there should be no need to override or inherit here -- `skippy-native-runtime` should be configured exactly the same way `mesh-llm` is by virtue of belonging to the same instance of Nixpkgs.
