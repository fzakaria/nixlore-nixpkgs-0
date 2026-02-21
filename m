From: "ItsAzM8" <ItsAzM8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Sat, 21 Feb 2026 05:13:06 +0000
Message-ID: <487858.rc2835844541@nixpkgs.nixlore.dev>
In-Reply-To: <487858.rc2807657107@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev> <487858.rc2807657107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858#discussion_r2835844541
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -17,6 +17,11 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> +  phases = [
> +    "unpackPhase"
> +    "installPhase"
> +  ];

I'm still able to replicate it on latest master. I'm testing it by doing a build with `/nix/store/26qbg4xm4wi24pkh2iszmxn3gnfnjazf-fabricmanager-570.172.08` to grab the path to the build derivation, and then just running `/nix/store/...-fabricmanager-570.172.08/bin/nv-fabricmanager`.

If all I was to do was to add these two phases back, things work again.
