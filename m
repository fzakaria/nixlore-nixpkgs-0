From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.hailo8, hailo8-firmware: fix installation and modernize
Date: Tue, 24 Nov 2026 17:57:07 +0000
Message-ID: <592652.rc4684294993@nixpkgs.nixlore.dev>
In-Reply-To: <592652.patch.21058e06a5b5@nixpkgs.nixlore.dev>
References: <592652@nixpkgs.nixlore.dev> <592652.patch.21058e06a5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592652#discussion_r4684294993
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hailo8-firmware/package.nix b/pkgs/by-name/ha/hailo8-firmware/package.nix
> @@ -19,19 +18,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    cp -a $src $out/lib/firmware/hailo8_fw.bin
> +    install -Dm644 "$src" "$out/lib/firmware/hailo/hailo8_fw.bin"
>  
>      runHook postInstall
>    '';
>  
> -  __structuredAttrs = true;
> -

And moved again in another commit, please don't.
