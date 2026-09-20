From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-cccl: init at 1.2.0
Date: Sun, 20 Sep 2026 09:12:27 +0000
Message-ID: <550937.rc4056595339@nixpkgs.nixlore.dev>
In-Reply-To: <550937.rc3952171311@nixpkgs.nixlore.dev>
References: <550937@nixpkgs.nixlore.dev> <550937.rc3952171311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550937#discussion_r4056595339
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-cccl/default.nix b/pkgs/development/python-modules/cuda-cccl/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +  ];
> +
> +  # Tests require access to a GPU
> +  doCheck = false;
> +  passthru = {
> +    gpuCheck = finalAttrs.finalPackage.overrideAttrs {
> +      requiredSystemFeatures = [ "cuda" ];
> +      doInstallCheck = true;

Yes, `buildPythonPackage` maps `checkPhase` to `installCheckPhase`, so when using `overrideAttrs` (and not `overridePythonAttrs`), it's indeed `doInstallCheck` that triggers the tests.
