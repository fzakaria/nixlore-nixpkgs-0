From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tests: Use autoFormat
Date: Sun, 24 Aug 2025 19:00:02 +0000
Message-ID: <434312.rc2296771412@nixpkgs.nixlore.dev>
In-Reply-To: <434312.patch.dc4a8f961ae3@nixpkgs.nixlore.dev>
References: <434312@nixpkgs.nixlore.dev> <434312.patch.dc4a8f961ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434312#discussion_r2296771412
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hardened.nix b/nixos/tests/hardened.nix
> @@ -24,14 +24,17 @@
> [...]
> -      virtualisation.emptyDiskImages = [ 4096 ];
> -      boot.initrd.postDeviceCommands = ''
> -        ${pkgs.dosfstools}/bin/mkfs.vfat -n EFISYS /dev/vdb
> -      '';
> +      virtualisation.emptyDiskImages = [
> +        {
> +          size = 4096;
> +          driveConfig.deviceExtraOpts.serial = "EFISYS";

nit:
```suggestion
          driveConfig.deviceExtraOpts.serial = "efi";
```
or `"esp"`, since we’re not bound by FAT‐32 label format limitatinos now.
