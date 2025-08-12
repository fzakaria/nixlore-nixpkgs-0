From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: silence various warnings
Date: Tue, 12 Aug 2025 13:17:22 +0000
Message-ID: <432704.rc2269817086@nixpkgs.nixlore.dev>
In-Reply-To: <432704.rc2268162501@nixpkgs.nixlore.dev>
References: <432704@nixpkgs.nixlore.dev> <432704.rc2268162501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432704#discussion_r2269817086
X-GitHub-Login: philiptaron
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

The main reason that I like making an empty `/usr` (and this is just me, the @NixOS/systemd team members might have a different opinion) is that `ProtectSystem` might gain other semantics beyond remounting usr as read-only. Making an empty `/usr` allows us to remain in the "default" zone with systemd settings.
