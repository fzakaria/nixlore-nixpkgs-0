From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/parallels-guest: fix prltoolsd on NixOS for Parallels 26+
Date: Sun, 26 Apr 2026 05:39:35 +0000
Message-ID: <513034.rc3143040568@nixpkgs.nixlore.dev>
In-Reply-To: <513034.patch.d554c58f5ea5@nixpkgs.nixlore.dev>
References: <513034@nixpkgs.nixlore.dev> <513034.patch.d554c58f5ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513034#discussion_r3143040568
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -47,10 +47,24 @@ in
>  
>      services.timesyncd.enable = false;
>  
> +    # Parallels Desktop 26+ mounts shared folders under /mnt/psf by default.
> +    # prltoolsd tries to create subdirectories there at runtime, which fails
> +    # if /mnt/psf does not exist. Create it declaratively via tmpfiles.
> +    systemd.tmpfiles.rules = [
> +      "d /mnt/psf 0755 root root - -"

From my local testing with Parallels Desktop 26.3.1 with both official Ubuntu 24.04.3 VM and my custom NixOS 25.11 VM, the shared folders seems to be mounted under `/media/psf` instead of `/mnt/psf`. Could you elaborate on your testing configuration so I can help testing the change? Thanks!

https://github.com/user-attachments/assets/7d03cc73-6b8c-479c-a15d-00b75b4dc7a8

https://github.com/user-attachments/assets/c5001f64-964b-4eb3-b417-a8a9b14aba38
