From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/azure-image: add additionalSize option
Date: Tue, 10 Feb 2026 19:20:51 +0000
Message-ID: <485252.rc2789797774@nixpkgs.nixlore.dev>
In-Reply-To: <485252.rc2787007918@nixpkgs.nixlore.dev>
References: <485252@nixpkgs.nixlore.dev> <485252.rc2787007918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485252#discussion_r2789797774
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -81,8 +89,11 @@ in
> [...]
>        format = "raw";
>        postVM = ''
> -        ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/${config.image.fileName}
> +        ${lib.getExe' pkgs.vmTools.qemu "qemu-img"} convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/${config.image.fileName}
>          rm $diskImage
> +      ''
> +      + lib.optionalString (cfg.additionalSpace > 0) ''
> +        ${lib.getExe' pkgs.vmTools.qemu "qemu-img"} resize -f raw $out/${config.image.fileName} +${toString cfg.additionalSpace}M

If that's the case, it's pretty weird and warrants at least comment IMO.

I suspect it might work incidentally by just changing the allocated file size only and therefore truncate/fallocate might be clearer than a qemu-img call with the wrong format
