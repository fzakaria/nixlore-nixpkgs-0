From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Sun, 24 May 2026 17:13:16 +0000
Message-ID: <523484.rc3295021848@nixpkgs.nixlore.dev>
In-Reply-To: <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3295021848
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -376,60 +375,37 @@ let
> [...]
> +        nativeCheckInputs = [ ];
> +      });
>  
> -      # authentik is currently not compatible with v1.18 and fails with the following error:
> -      # > AttributeError: 'Namespace' object has no attribute 'worker_fork_timeout'. Did you mean: 'worker_shutdown_timeout'?
> -      dramatiq = prev.dramatiq.overrideAttrs (_: rec {
> -        version = "1.17.1";
> +      # authentik requires a newer dramatiq than the nixpkgs default.

Same here, please update python3Packages.dramatiq.
