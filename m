From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocmPackages.rocprofiler-sdk: init at 7.2.1
Date: Wed, 08 Apr 2026 02:11:16 +0000
Message-ID: <506820.rc3048825355@nixpkgs.nixlore.dev>
In-Reply-To: <506820.rc3036404854@nixpkgs.nixlore.dev>
References: <506820@nixpkgs.nixlore.dev> <506820.rc3036404854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820#discussion_r3048825355
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +    (fetchpatch {
> +      # [rocprofiler-sdk] stop manually setting warning flags on integration tests
> +      url = "https://github.com/ROCm/rocm-systems/commit/77b9f43b2f0aafafb7088d42cc31b756a716874d.patch";
> +      hash = "sha256-PHsHqBUus3vXxfSGlBQkADDiCk4mwcZos6LsvUw395w=";
> +      relative = "projects/rocprofiler-sdk";
> +      excludes = [ "tests/bin/roctx-pause-resume/CMakeLists.txt" ];
> +    })
> +  ];

I'm happy with merging sooner and iterating if upstream reports issues - especially since this is a new package, if something turns out to be wrong it seems unlikely for it to have fallout for existing working usecases.

LMK if you agree or not, happy to wait if you don't feel it's ready.
