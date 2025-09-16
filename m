From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/firmware: remove restrictive hardware.enableAllFirmware assertion
Date: Tue, 16 Sep 2025 13:10:22 +0000
Message-ID: <441240.rc2352462086@nixpkgs.nixlore.dev>
In-Reply-To: <441240.rc2331538967@nixpkgs.nixlore.dev>
References: <441240@nixpkgs.nixlore.dev> <441240.rc2331538967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441240#discussion_r2352462086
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

> ```suggestion
>     hardware.enableAllFirmware = lib.mkOption {
>       default = false;
>       description = ''
>         Whether to enable all firmware regardless of license.
>
>         Please note that this requires you to configure Nixpkgs
>         to enable unfree packages. See the Nixpkgs reference manual
>         for more information.
>       '';
>     };
> ```
>
> In my opinion I think this looks a little bit cleaner and more readable since it's not one massively long line of text.

What about inheriting `mkEnableOption`'s

```nix
{
  default = false;
  example = true;
  description = "Whether to enable ${name}.";
  type = lib.types.bool;
}
```

default values and keeping my description with:

```suggestion
    hardware.enableAllFirmware = lib.mkEnableOption null // {
      description = ''
        Whether to enable all firmware, including unfree packages that must be
        explictly allowed. Alternatively, use the
        hardware.enableRedistributableFirmware option.
      '';
    };
```

Duplicating the `"Whether to enable ${name}."` `description` allows properly wrapping it at 80 characters.

I just noticed that `hardware.enableRedistributableFirmware` should be code formatted:

```suggestion
    hardware.enableAllFirmware = lib.mkEnableOption null // {
      description = ''
        Whether to enable all firmware, including unfree packages that must be
        explictly allowed. Alternatively, use the
        `hardware.enableRedistributableFirmware` option.
      '';
    };
```

> EDIT: Also include a reference to the Nixpkgs reference manual about unfree packages, so we don't need to descriptively mention `allowUnfree`, `allowUnfreePredicate`, and others. Probably as a link so it's easily accessible via https://search.nixos.org.

I am not very familiar with [the Markdown dialect for options](https://github.com/NixOS/nixpkgs/blob/c01f670ddf4379786a5b4a40bad83bd7acd0b2ba/doc/README.md?plain=1#L68-L179), but do you mean:

```suggestion
    hardware.enableAllFirmware = lib.mkEnableOption null // {
      description = ''
        Whether to enable all firmware, including [unfree packages that must be
        explictly
        allowed](https://nixos.org/manual/nixpkgs/unstable/#sec-allow-unfree).
        Alternatively, use the {option}`hardware.enableRedistributableFirmware`
        option.
      '';
    };
```
