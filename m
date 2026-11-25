From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.hailo8, hailo8-firmware: fix installation and modernize
Date: Wed, 25 Nov 2026 20:46:46 +0000
Message-ID: <592652.rc4700678832@nixpkgs.nixlore.dev>
In-Reply-To: <592652.patch.21058e06a5b5@nixpkgs.nixlore.dev>
References: <592652@nixpkgs.nixlore.dev> <592652.patch.21058e06a5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592652#discussion_r4700678832
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hailo8-firmware/package.nix b/pkgs/by-name/ha/hailo8-firmware/package.nix
> @@ -14,6 +14,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  # Require review if a new firmware release changes the license text.
> +  firmwareEula = fetchurl {
> +    name = "hailo-firmware-eula-${finalAttrs.version}";
> +    url = "https://raw.githubusercontent.com/hailo-ai/hailort/v${finalAttrs.version}/hailort/hailo_firmware_eula";
> +    hash = "sha256-uaHLTHRuj7Eu1A3qQifuh5PCECrVNr5VqEE51JhMirg=";
> +  };

Now that we have the EULA in the license metadata, can we drop this?
