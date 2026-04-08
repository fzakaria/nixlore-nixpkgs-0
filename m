From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nix-required-mounts.presets.zluda.enable: init
Date: Wed, 08 Apr 2026 14:11:06 +0000
Message-ID: <501095.rc3051913778@nixpkgs.nixlore.dev>
In-Reply-To: <501095.rc3007300448@nixpkgs.nixlore.dev>
References: <501095@nixpkgs.nixlore.dev> <501095.rc3007300448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501095#discussion_r3051913778
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
> @@ -62,21 +62,48 @@ let
> [...]
>    options.programs.nix-required-mounts = {
>      enable = lib.mkEnableOption "Expose extra paths to the sandbox depending on derivations' requiredSystemFeatures";
> -    presets.nvidia-gpu.enable = lib.mkEnableOption ''
> -      Declare the support for derivations that require an Nvidia GPU to be
> -      available, e.g. derivations with `requiredSystemFeatures = [ "cuda" ]`.
> -      This mounts the corresponding userspace drivers and device nodes in the
> -      sandbox, but only for derivations that request these special features.
> +    presets = {

i appreciate the discussion of taste/opinion.

in general, i see the advantage of full paths in sorting (in vim you can just visually select and then sort and then it's nice and ordered).

But in general i like thinking in scopes and abstractions. coherent blocks describe stuff that belongs together to the same domain and allows for concentrating on this particular scope while forgetting the world around it. in this particular context it's only visual taste, of course. but that's the reason why i like blocks instead of lists of noisy full paths.
