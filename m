From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.virtualbox: move to pkgs/by-name/vi/virtualbox/kernel.nix and fix override
Date: Mon, 30 Nov 2026 12:57:49 +0000
Message-ID: <594659.rc4739485909@nixpkgs.nixlore.dev>
In-Reply-To: <594659.rc4731956621@nixpkgs.nixlore.dev>
References: <594659@nixpkgs.nixlore.dev> <594659.rc4731956621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594659#discussion_r4739485909
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -527,7 +527,7 @@ in
>  
>          virtio_vmmci = callPackage ../os-specific/linux/virtio_vmmci { };
>  
> -        virtualbox = callPackage ../os-specific/linux/virtualbox { };
> +        virtualbox = callPackage ../by-name/vi/virtualbox/kernel.nix { };

I'm slightly leaning towards moving these to by-name to keep related files closer, but I don't have a strong opinion on it.
In c47f6ea2fcb7 `virtualboxGuestAdditions` was also moved to a `callPackage` from by-name.

I'll merge this to unblock the eval failure, if you feel like this (and guest-additions or other packages) should be moved back to the old structure, feel free to open a new PR.
