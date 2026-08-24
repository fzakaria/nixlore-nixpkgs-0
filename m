From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Mon, 24 Aug 2026 04:32:33 +0000
Message-ID: <469112.rc3840717069@nixpkgs.nixlore.dev>
In-Reply-To: <469112.rc3839745363@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.rc3839745363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r3840717069
X-GitHub-Login: h7x4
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

AFAIK, virtio-blk does not have any SMART data, but some of the other virtual device providers do, see for example https://github.com/qemu/qemu/blob/eea8fe61b8be8f3016e522e6af24924a0266ca95/hw/ide/core.c#L63-L64

I'm pretty certain it should be possible to add a fresh `ide-hd` device to the qemu options, and then query some constant temperature value that's hardcoded into the code linked above. You may have to register the 190 field into `dbEntries` for hddtemp to recognize it.
