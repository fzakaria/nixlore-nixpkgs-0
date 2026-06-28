From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: allow customizing tmpfs options
Date: Sun, 28 Jun 2026 06:18:20 +0000
Message-ID: <495404.rc3487450463@nixpkgs.nixlore.dev>
In-Reply-To: <495404.rc3293550761@nixpkgs.nixlore.dev>
References: <495404@nixpkgs.nixlore.dev> <495404.rc3293550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495404#discussion_r3487450463
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -60,25 +60,52 @@ in
> [...]
> +        '';
> +      };
>      };
>    };
>  
>    config = {
> -    # When changing remember to update /tmp mount in virtualisation/qemu-vm.nix
> +    boot.tmp.tmpfsFinalOptions = [

I personally would actually like to have `tmpfsFinalOptions` exposed since I mount an extra tmpfs on my systems for manual use; I currently use [a terrible hack](https://git.federated.nexus/electria/nixowos/src/branch/main/defaults/system.nix#:~:text=fileSystems.%22,%7D%3B) to copy the mount options.

Although if there's a better way I'd love to hear it.
