From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uki: allow deviceTree to be excluded from UKI
Date: Tue, 28 Jul 2026 21:12:24 +0000
Message-ID: <546814.rc3669220319@nixpkgs.nixlore.dev>
In-Reply-To: <546814.patch.e949e860013c@nixpkgs.nixlore.dev>
References: <546814@nixpkgs.nixlore.dev> <546814.patch.e949e860013c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546814#discussion_r3669220319
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
> @@ -87,11 +103,9 @@ in
> [...]
>          EFIArch = lib.mkOptionDefault efiArch;
>        }
> -      //
> -        lib.optionalAttrs (config.hardware.deviceTree.enable && config.hardware.deviceTree.name != null)
> -          {
> -            DeviceTree = lib.mkOptionDefault "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
> -          };
> +      // lib.optionalAttrs cfg.includeDeviceTree {

We want `mkIf` here?

edit: Ah, I see this is just keeping it as it was before. If you're up for it, I think something like below would be good

```nix
boot.uki.settings = {
  UKI = mkMerge [
    { /* existing stuff */ }
    (mkIf cfg.includeDeviceTree { /* devicetree stuff */ })
  ];
}
```
