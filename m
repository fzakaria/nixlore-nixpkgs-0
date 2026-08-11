From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Tue, 11 Aug 2026 09:58:06 +0000
Message-ID: <551178.rc3756933676@nixpkgs.nixlore.dev>
In-Reply-To: <551178.rc3754392313@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.rc3754392313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3756933676
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/config-nix-unit.nix b/pkgs/test/config-nix-unit.nix
> @@ -0,0 +1,359 @@
> [...]
> +            device = "/dev/sda1";
> +            fsType = "ext4";
> +          };
> +          boot.loader.grub.devices = [ "/dev/sda" ];
> +        }
> +      ]
> +      ++ modules;
> +    };

@MattSturgeon What location would you propose?
The test is exercising configuring nixpkgs. i.e. `import nixpkgs {allowUnfree = true;}` Its unfortunate that the module that defines these options itself lives in a nixos subfolder.
