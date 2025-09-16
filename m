From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/firmware: remove restrictive hardware.enableAllFirmware assertion
Date: Tue, 16 Sep 2025 16:55:23 +0000
Message-ID: <441240.rc2353115384@nixpkgs.nixlore.dev>
In-Reply-To: <441240.rc2331538967@nixpkgs.nixlore.dev>
References: <441240@nixpkgs.nixlore.dev> <441240.rc2331538967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441240#discussion_r2353115384
X-GitHub-Login: trueNAHO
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

> > Duplicating the `"Whether to enable ${name}."` `description` allows properly wrapping it at 80 characters.
>
> Using the mkEnableOption with more elaborate texts is very error prone and just repeating the 3 options is not an issue. Also we do not have a 80 character line limit and it creates more problems than it solves like that your link is not searchable in code via grep.
>
> One sentence per line is way more readable for many people including the ones with reading problems.
>
> ```suggestion
>     hardware.enableAllFirmware = lib.mkOption {
>       default = false;
>       description = ''
>         Whether to enable all firmware regardless of license.
>
>         Please note that this requires you to configure Nixpkgs to enable unfree packages.
>         See the Nixpkgs reference manual for more information.
>       '';
>     };
> ```

Should we not concisely merge the "regardless of license" and "enable unfree packages" aspects from

> ```
>         Whether to enable all firmware regardless of license.
>
>         Please note that this requires you to configure Nixpkgs to enable unfree packages.
> ```

as:

> ```
>         Whether to enable all firmware, including unfree packages that must be
>         explictly allowed.
> ```

The

> ```
>         See the Nixpkgs reference manual for more information.
> ```

information is implicitly included in the following link, while pointing to the actual section:

> ```
>         Whether to enable all firmware, including [unfree packages that must be
>         explictly
>         allowed](https://nixos.org/manual/nixpkgs/unstable/#sec-allow-unfree).
> ```

With all that in mind, what about:

```suggestion
    hardware.enableAllFirmware = lib.mkOption {
      default = false;
      example = true;

      description = ''
        Whether to enable all firmware, including [unfree packages that must be explictly allowed](https://nixos.org/manual/nixpkgs/unstable/#sec-allow-unfree).

        Alternatively, use the {option}`hardware.enableRedistributableFirmware` option.
      '';

      type = lib.types.bool;
    };
```
