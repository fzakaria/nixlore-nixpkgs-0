From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/firmware: remove restrictive hardware.enableAllFirmware assertion
Date: Mon, 08 Sep 2025 22:45:55 +0000
Message-ID: <441240.rc2331538967@nixpkgs.nixlore.dev>
In-Reply-To: <441240.patch.ea7e940d6fbc@nixpkgs.nixlore.dev>
References: <441240@nixpkgs.nixlore.dev> <441240.patch.ea7e940d6fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441240#discussion_r2331538967
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -36,7 +36,7 @@ in
>  
>    options = {
>  
> -    hardware.enableAllFirmware = lib.mkEnableOption "all firmware regardless of license";
> +    hardware.enableAllFirmware = lib.mkEnableOption "all firmware, including unfree packages that must be explictly allowed. Alternatively, use the hardware.enableRedistributableFirmware option";

```suggestion
    hardware.enableAllFirmware = lib.mkOption {
      default = false;
      description = ''
        Whether to enable all firmware regardless of license.
        
        Please note that this requires you to configure Nixpkgs
        to enable unfree packages. See the Nixpkgs reference manual
        for more information.
      '';
    };
```

In my opinion I think this looks a little bit cleaner and more readable since it's not one massively long line of text.

EDIT: Also include a reference to the Nixpkgs reference manual about unfree packages, so we don't need to descriptively mention `allowUnfree`, `allowUnfreePredicate`, and others. Probably as a link so it's easily accessible via https://search.nixos.org.
