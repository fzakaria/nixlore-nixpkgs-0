From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfs: install userspace utils for the new NTFS (NTFSPLUS) driver
Date: Fri, 03 Jul 2026 07:25:45 +0000
Message-ID: <538047.rc3518174769@nixpkgs.nixlore.dev>
In-Reply-To: <538047.patch.a1161a601c5e@nixpkgs.nixlore.dev>
References: <538047@nixpkgs.nixlore.dev> <538047.patch.a1161a601c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538047#discussion_r3518174769
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/ntfs.nix b/nixos/modules/tasks/filesystems/ntfs.nix
> @@ -4,15 +4,26 @@
> [...]
>  
> -        system.fsPackages = [ pkgs.ntfs3g ];
> +    (lib.mkIf (ntfs3gEnabled || (ntfsEnabled && !ntfsPlusSupported)) {
> +      system.fsPackages = [ pkgs.ntfs3g ];
>  
> -      };
> +      boot.initrd.availableKernelModules = lib.optionals initrdSupport [ "ntfs3" ];
> +    })

Same as above: use `boot.initrd.kernelModules` instead of `boot.initrd.availableKernelModules` so the module is loaded in stage-1 when NTFS is needed in the initrd.
