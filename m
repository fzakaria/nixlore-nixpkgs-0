From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: migrate to meta.problems
Date: Fri, 31 Jul 2026 09:33:07 +0000
Message-ID: <533181.rc3689464146@nixpkgs.nixlore.dev>
In-Reply-To: <533181.patch.10841d384bac@nixpkgs.nixlore.dev>
References: <533181@nixpkgs.nixlore.dev> <533181.patch.10841d384bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533181#discussion_r3689464146
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
> @@ -114,6 +60,64 @@ buildRedist (
> [...]
> +          cudnnAtLeast85 = cudnnAtLeast88 || cudnnAtLeast "8.5";
> +
> +          allCCNewerThan75 = lib.all (lib.flip lib.versionAtLeast "7.5") cudaCapabilities;
> +          allCCNewerThan50 = allCCNewerThan75 || lib.all (lib.flip lib.versionAtLeast "5.0") cudaCapabilities;
> +          allCCNewerThan35 = allCCNewerThan50 || lib.all (lib.flip lib.versionAtLeast "3.5") cudaCapabilities;
> +        in
> +        # https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-850/support-matrix/index.html#cudnn-cuda-hardware-versions
> +        lib.optionalAttrs (cudnnAtLeast85 && !allCCNewerThan35) {

I've been working on #545234 and I'm wondering how we can combine the efforts such that this get easier on your / the consumer side. IMO we should support a list of unsupported reasons where each carriers a condition value that is used for the gating so you don't have to do this verbose `lib.optionalAttrs` dance for every condition. Any thoughts?
