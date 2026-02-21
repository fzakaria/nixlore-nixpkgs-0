From: "ItsAzM8" <ItsAzM8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Sat, 21 Feb 2026 05:36:24 +0000
Message-ID: <487858.rc2835859100@nixpkgs.nixlore.dev>
In-Reply-To: <487858.rc2807661746@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev> <487858.rc2807661746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858#discussion_r2835859100
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -59,9 +61,11 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
>  
> -    for b in $out/bin/*;do
> -      ${ldd} $b | grep -vqz "not found"
> +  checkPhase = ''
> +    for binary in $out/bin/*; do
> +      ${ldd} $binary | grep -vqz "not found"
>      done

Unsure why the -z is there. Just from me pulling the existing stuff over. I've applied your suggestions and dropped -z and -q. Reports the offending binary now.
