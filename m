From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.hailo8, hailo8-firmware: fix installation and modernize
Date: Tue, 24 Nov 2026 18:03:07 +0000
Message-ID: <592652.rc4684368299@nixpkgs.nixlore.dev>
In-Reply-To: <592652.patch.21058e06a5b5@nixpkgs.nixlore.dev>
References: <592652@nixpkgs.nixlore.dev> <592652.patch.21058e06a5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592652#discussion_r4684368299
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hailo8-firmware/package.nix b/pkgs/by-name/ha/hailo8-firmware/package.nix
> @@ -25,15 +32,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
>    meta = {
>      description = "Hailo 8 AI Accelerator firmware";
>      downloadPage = "https://github.com/hailo-ai/hailort-drivers/blob/hailo8/download_firmware.sh";
> -    # https://github.com/hailo-ai/hailort/blob/master/hailort/hailo_firmware_eula
>      license = lib.licenses.unfreeRedistributable;
> +    sourceProvenance = [ lib.sourceTypes.binaryFirmware ];

@jopejoe1 Can I get a second opinion? What is our position on shipping EULA files? Can we attach the EULA to the license somehow?
