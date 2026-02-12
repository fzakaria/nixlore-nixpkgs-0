From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Thu, 12 Feb 2026 06:22:19 +0000
Message-ID: <488199.rc2796972862@nixpkgs.nixlore.dev>
In-Reply-To: <488199.rc2796706309@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev> <488199.rc2796706309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#discussion_r2796972862
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
> @@ -62,7 +59,7 @@ let
>    defaults = {
>      nvidia-gpu.onFeatures = package.allowedPatterns.nvidia-gpu.onFeatures;
>      nvidia-gpu.paths = package.allowedPatterns.nvidia-gpu.paths ++ driverPaths;
> -    nvidia-gpu.unsafeFollowSymlinks = false;
> +    nvidia-gpu.unsafeFollowSymlinks = true;

Sorry about that. Should be there now.
