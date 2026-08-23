From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Sun, 23 Aug 2026 23:49:54 +0000
Message-ID: <469112.rc3839930353@nixpkgs.nixlore.dev>
In-Reply-To: <469112.rc3839745363@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.rc3839745363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r3839930353
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hddtemp.nix b/nixos/tests/hddtemp.nix
> @@ -0,0 +1,31 @@
> [...]
> +          "/dev/sdb"
> +        ];
> +        extraArgs = [ "--listen=127.0.0.1" ];
> +      };
> +    };
> +
> +  # system build-only test, nothing to actually run
> +  testScript = ''

I don't think it's possible.
I played a bit with qemu in driverInteractive, and did some googling afterwards.
It seems qemu doesn't emulate SMART, it _might_ be possible to do SMART pass-through, but I think at the level of passing through whole ATA/NVME controller into the VM.

Funny enough, it can recognize qemu CD-ROM and at least report that it's *a* device, but that doesn't give much coverage to actual SMART machinery - just that it can open scsi interface.
