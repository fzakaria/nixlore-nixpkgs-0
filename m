From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Sat, 30 May 2026 23:06:58 +0000
Message-ID: <523484.rc3329440216@nixpkgs.nixlore.dev>
In-Reply-To: <523484.rc3295021848@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.rc3295021848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3329440216
X-GitHub-Login: LisaScheers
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

waiting on https://github.com/NixOS/nixpkgs/pull/524033
