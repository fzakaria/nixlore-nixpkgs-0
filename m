From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: 0.26.1 -> 0.27.0; python3Packages.cwsandbox: init at 0.23.0
Date: Fri, 15 May 2026 07:38:48 +0000
Message-ID: <520058.rc3246636850@nixpkgs.nixlore.dev>
In-Reply-To: <520058.rc3245720666@nixpkgs.nixlore.dev>
References: <520058@nixpkgs.nixlore.dev> <520058.rc3245720666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520058#discussion_r3246636850
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -136,8 +139,15 @@ let
>      sourceRoot = "${src.name}/core";
>  
>      postPatch =
> -      # hardcode the `wandb-xpu` binary path.
> +      # Relax the Go toolchain requirement; nixpkgs ships 1.26.2.
>        ''
> +        substituteInPlace go.mod \

I don't think so. AFAIU, this is the minimal supported go version, not expected to match exactly.
