From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.24.0 -> 0.30.4
Date: Fri, 05 Jun 2026 10:59:47 +0000
Message-ID: <527892.rc3362186636@nixpkgs.nixlore.dev>
In-Reply-To: <527892.patch.6432d78bff4d@nixpkgs.nixlore.dev>
References: <527892@nixpkgs.nixlore.dev> <527892.patch.6432d78bff4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527892#discussion_r3362186636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -236,20 +255,75 @@ goBuild (finalAttrs: {
> [...]
>        cmakeFlagsRocmTargets = lib.optionalString enableRocm "-DAMDGPU_TARGETS='${rocmTargets}'";
> +      cmakeFlagsBackend = lib.optionalString (
> +        llamaBackend != ""
> +      ) "-DOLLAMA_LLAMA_BACKENDS=${llamaBackend}";
>  
>      in
>      ''
> +      ${lib.optionalString enableVulkan ''

Tip: Not doing string interpolation avoids extra intendation
