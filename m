From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: migrate to meta.problems
Date: Tue, 21 Jul 2026 13:33:25 +0000
Message-ID: <533181.rc3622575585@nixpkgs.nixlore.dev>
In-Reply-To: <533181.patch.10841d384bac@nixpkgs.nixlore.dev>
References: <533181@nixpkgs.nixlore.dev> <533181.patch.10841d384bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533181#discussion_r3622575585
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
> @@ -135,6 +124,20 @@ buildRedist (
>        changelog = "https://docs.nvidia.com/nsight-compute/ReleaseNotes";
>  
>        mainProgram = "ncu";
> +
> +      problems =
> +        lib.optionalAttrs (lib.versionOlder finalAttrs.version "2022.2.0" && qt5 == null) {
> +          qt5Missing = {
> +            kind = "broken";

Why not `unsupported` here?
