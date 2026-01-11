From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paddlepaddle: mark as broken for unsupported cuda versions
Date: Sun, 11 Jan 2026 16:37:59 +0000
Message-ID: <478801.rc2679861212@nixpkgs.nixlore.dev>
In-Reply-To: <478801.rc2678968555@nixpkgs.nixlore.dev>
References: <478801@nixpkgs.nixlore.dev> <478801.rc2678968555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478801#discussion_r2679861212
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -39,8 +39,9 @@ let
>    throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
>    systemSources = sources."${stdenv.hostPlatform.system}" or throwSystem;
>  
> -  supportedCudaVersions = lib.concatStringsSep ", " (builtins.attrNames systemSources.gpu);
> -  throwCuda = throw "Unsupported CUDA version: ${cudaVersion}. Supported versions: ${supportedCudaVersions}";
> +  supportedCudaVersions = builtins.attrNames systemSources.gpu;
> +  supportedCudaVersionsString = lib.concatStringsSep ", " supportedCudaVersions;
> +  throwCuda = throw "Unsupported CUDA version: ${cudaVersion}. Supported versions: ${supportedCudaVersionsString}";

`{ src = null; meta.badPlatforms = [ ... ];`, until an implementation of https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md is merged; Connor also recently started using `traceVerbose` in `cuda-modules`, in addition to `broken/badPlatforms`
