From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grow-partition: add support for btrfs fileSystem
Date: Mon, 29 Sep 2025 17:35:06 +0000
Message-ID: <447165.rc2388719746@nixpkgs.nixlore.dev>
In-Reply-To: <447165.patch.f7004efa7021@nixpkgs.nixlore.dev>
References: <447165@nixpkgs.nixlore.dev> <447165.patch.f7004efa7021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447165#discussion_r2388719746
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/grow-partition.nix b/nixos/modules/system/boot/grow-partition.nix
> @@ -9,30 +9,49 @@
> [...]
> +  cfg = config.boot.growPartition;
> +  rootIsBtrfs = config.fileSystems.${cfg.mountPoint}.fsType or null == "btrfs";
> +in
>  
>  {
>    imports = [
> -    (mkRenamedOptionModule [ "virtualisation" "growPartition" ] [ "boot" "growPartition" ])
> +    (lib.mkRenamedOptionModule [ "virtualisation" "growPartition" ] [ "boot" "growPartition" "enable" ])

```suggestion
    (lib.mkRenamedOptionModule [ "virtualisation" "growPartition" ] [ "boot" "growPartition" "enable" ])
    (lib.mkRenamedOptionModule [ "boot" "growPartition" ] [ "boot" "growPartition" "enable" ])
```
I think this would help users more.
