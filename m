From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cuda-bindings: init at 12.8.0
Date: Mon, 26 Jan 2026 13:43:05 +0000
Message-ID: <482638.rc2727662949@nixpkgs.nixlore.dev>
In-Reply-To: <482638.rc2723168939@nixpkgs.nixlore.dev>
References: <482638@nixpkgs.nixlore.dev> <482638.rc2723168939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482638#discussion_r2727662949
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +  # passthru
> +  cuda-bindings,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "cuda-bindings";
> +  version = "12.8.0";

Unfortunately, `cudaPackages.cudaMajorMinorPatchVersion` is currently `12.8.1` whereas `cuda-bindings` doesn't have a 12.8.1 release.
I'm afraid we'll have to "hardcode" the version for this package independently of the current `cudaPackages` version.
