From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: silence various warnings
Date: Tue, 12 Aug 2025 07:03:21 +0000
Message-ID: <432704.rc2268805008@nixpkgs.nixlore.dev>
In-Reply-To: <432704.rc2268165508@nixpkgs.nixlore.dev>
References: <432704@nixpkgs.nixlore.dev> <432704.rc2268165508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432704#discussion_r2268805008
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -170,10 +170,15 @@ in
> [...]
> +      default = {
> +        # Defaults to true in the initrd. Setting to false prevents systemd
> +        # from attempting to remount a non-existent `/usr` as read-only.
> +        ProtectSystem = false;
> +      };
>        defaultText = lib.literalExpression ''
>          {
>            DefaultEnvironment = "PATH=/bin:/sbin";

Sorry I don't understand, are you suggesting to move the `ProtectSystem = false` from the option definition down to where the `Manager` settings are set in that commit? Also in that commit it doesn't remove `DefaultEnvironment`, it just moves it from being implemented directly in the config to being implemented using the option, unless I'm not understanding it properly it's still the default?
