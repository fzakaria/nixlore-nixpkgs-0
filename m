From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: silence various warnings
Date: Fri, 15 Aug 2025 12:08:52 +0000
Message-ID: <432704.rc2278880676@nixpkgs.nixlore.dev>
In-Reply-To: <432704.rc2268162501@nixpkgs.nixlore.dev>
References: <432704@nixpkgs.nixlore.dev> <432704.rc2268162501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432704#discussion_r2278880676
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

After a few days thinking I will concede that making an empty `/usr` is better, like you said, to be more compatible with systemd defaults in the future. I updated it to do that instead.
