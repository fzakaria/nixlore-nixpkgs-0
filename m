From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moshi: 0.2.5 -> 0.2.12
Date: Sun, 09 Aug 2026 17:10:44 +0000
Message-ID: <550748.rc3744579425@nixpkgs.nixlore.dev>
In-Reply-To: <550748.patch.b6200cdeed06@nixpkgs.nixlore.dev>
References: <550748@nixpkgs.nixlore.dev> <550748.patch.b6200cdeed06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550748#discussion_r3744579425
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moshi/package.nix b/pkgs/by-name/mo/moshi/package.nix
> @@ -133,5 +139,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      maintainers = with lib.maintainers; [ GaetanLepage ];
>      platforms = lib.platforms.all;
>      mainProgram = "moshi-cli";
> +    problems = lib.optionalAttrs (config.cudaSupport && (cudaPackages.cudaAtLeast "12.9")) {
> +      unsupported-cuda-version = {
> +        message = ''
> +          cudaPackages is too old (${cudaPackages.cudaMajorMinorVersion}).

You mean it’s too new?
