From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: silence various warnings
Date: Tue, 12 Aug 2025 06:57:38 +0000
Message-ID: <432704.rc2268793082@nixpkgs.nixlore.dev>
In-Reply-To: <432704.rc2268162501@nixpkgs.nixlore.dev>
References: <432704@nixpkgs.nixlore.dev> <432704.rc2268162501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432704#discussion_r2268793082
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -170,10 +170,15 @@ in
>      };
>  
>      settings.Manager = mkOption {
> -      default = { };
> +      default = {
> +        # Defaults to true in the initrd. Setting to false prevents systemd
> +        # from attempting to remount a non-existent `/usr` as read-only.
> +        ProtectSystem = false;

My logic here was to prevent systemd from wasting time remounting it at all (since it would be empty anyway, it's not useful to remount it as read-only) instead of simply silencing it. But I'm happy to change it to create an empty `/usr` if that's better (or maybe do both?), since technically it's fewer characters of code.

Here is the relevant code in systemd, it doesn't check if `/usr` is empty and will always remount it, unless ProtectSystem disabled:

https://github.com/systemd/systemd/blob/5bd2538405660b10290bafdfa992a97970bffcc9/src/core/main.c#L1813-L1840
