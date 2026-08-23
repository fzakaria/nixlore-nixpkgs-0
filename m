From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Sun, 23 Aug 2026 22:18:17 +0000
Message-ID: <469112.rc3839745363@nixpkgs.nixlore.dev>
In-Reply-To: <469112.patch.f95f5b2a4945@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.patch.f95f5b2a4945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r3839745363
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

If possible, it would be nice with a test that actually tests that the service is able to read metadata from the disks.

I think the qemu virtual device drivers might serve some sensible looking smart data, maybe you could add some `-drive`s to `virtualisation.qemu.options` and see if you can query them?
