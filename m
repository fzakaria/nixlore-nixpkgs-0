From: "Snektron" <Snektron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocmPackages.rocprofiler-sdk: init at 7.2.1
Date: Mon, 13 Apr 2026 17:08:47 +0000
Message-ID: <506820.rc3074602353@nixpkgs.nixlore.dev>
In-Reply-To: <506820.rc3044536090@nixpkgs.nixlore.dev>
References: <506820@nixpkgs.nixlore.dev> <506820.rc3044536090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820#discussion_r3074602353
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
> @@ -0,0 +1,192 @@
> [...]
> +  ++ lib.optionals (buildTests || buildSamples) [
> +    # rocprofiler-sdk normally doesn't depend on which GPU is in the system, only when
> +    # building tests or samples.
> +    (lib.cmakeFeature "GPU_TARGETS" (lib.concatStringsSep ";" gpuTargets))
> +  ];
> +
> +  doCheck = false; # Requires GPU
> +

I've applied this suggestion exactly, seems to work fine.
