From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: run upstream test suite
Date: Sun, 28 Jun 2026 16:19:14 +0000
Message-ID: <502029.rc3488171305@nixpkgs.nixlore.dev>
In-Reply-To: <502029.patch.4e1d75500f5e@nixpkgs.nixlore.dev>
References: <502029@nixpkgs.nixlore.dev> <502029.patch.4e1d75500f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502029#discussion_r3488171305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
> @@ -25,23 +28,55 @@ buildGoModule (finalAttrs: {
> [...]
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +  # tests use dynamic port assignment via port `0`
> +  __darwinAllowLocalNetworking = true;
> +
> +  preCheck = ''
> +    export version="${finalAttrs.src.tag}"
> +    export GOFLAGS=''${GOFLAGS//-trimpath/}

Please set allowGoReference = true; instead
