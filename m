From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Mon, 15 Sep 2025 00:14:42 +0000
Message-ID: <427944.rc2347669725@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.3ac14a6e49de@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.3ac14a6e49de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2347669725
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -217,28 +217,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        # 940/1 - never released publicly, maybe HPE cray specific MI3xx?
> -      "942" # MI300
> -      # "10-1-generic"
> +      "942" # MI300A/X, MI325X
> +      # "950" #  MI350X TODO: Expected in ROCm 7.x
> +      # "10-1-generic" # fine for all RDNA1 cards
>        "1010"
> -      "1012"

It was an error for us to build 1012 by default in previous versions, our ISA compat patches allow 1010 to load for 1012 so this just wasted resources.
