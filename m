From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.hailo8, hailo8-firmware: fix installation and modernize
Date: Tue, 24 Nov 2026 19:43:18 +0000
Message-ID: <592652.rc4685562074@nixpkgs.nixlore.dev>
In-Reply-To: <592652.rc4684368299@nixpkgs.nixlore.dev>
References: <592652@nixpkgs.nixlore.dev> <592652.rc4684368299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592652#discussion_r4685562074
X-GitHub-Login: jopejoe1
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

> What is our position on shipping EULA files?

We currently don't really have any guidelines regarding that, but we tend to not include it, but some EULA (also some FOSS licenses) have it written in them that we are required to-do to include it (which we often don't), so yeah we should include those, but are currently missing any specifics of how we want to do that. 

> Can we attach the EULA to the license somehow?

We can use `lib.licenses.mkLicense` to create a custom license for the EULA here. Something like this:

```
lib.licenses.mkLicense {
  shortName = "hailoEula";
  fullName = "Hailo Firmware EULA";
  url = "https://github.com/hailo-ai/hailort/blob/master/hailort/hailo_firmware_eula";
  free = false;
  redistributable = true;
}
```
