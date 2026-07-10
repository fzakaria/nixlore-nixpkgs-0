From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immichframe: harden and fix tests
Date: Fri, 10 Jul 2026 18:51:20 +0000
Message-ID: <540256.rc3561282107@nixpkgs.nixlore.dev>
In-Reply-To: <540256.rc3557674818@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev> <540256.rc3557674818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256#discussion_r3561282107
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immichframe.nix b/nixos/tests/web-apps/immichframe.nix
> @@ -15,11 +23,18 @@ in
> [...]
> +        ../common/x11.nix
> +      ];
>  
>        # When setting this to 2500 I got "Kernel panic - not syncing: Out of
>        # memory: compulsory panic_on_oom is enabled".
> +      hardware.graphics.enable = true;
>        virtualisation.memorySize = 3000;
> +      virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci,xres=1020,yres=768" ];

This is not a blocking comment, just musing about how we can improve things for everyone.

Is there anything worth putting in the nixos test driver defaults? You could imagine some of these qemu options getting set automatically when `hardware.graphics.enable` is turned on.
