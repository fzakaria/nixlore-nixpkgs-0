From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Tue, 11 Aug 2026 00:14:23 +0000
Message-ID: <551178.rc3754383078@nixpkgs.nixlore.dev>
In-Reply-To: <551178.r4901897556@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.r4901897556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3754383078
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/config-nix-unit.nix b/pkgs/test/config-nix-unit.nix
> @@ -0,0 +1,359 @@
> [...]
> +
> +          nixpkgs.hostPlatform = "x86_64-linux";
> +          fileSystems."/" = {
> +            device = "/dev/sda1";
> +            fsType = "ext4";
> +          };
> +          boot.loader.grub.devices = [ "/dev/sda" ];
> +        }

Alternatively, couldn't we just _not_ check `config.assertions` and `config.warnings`? If we also need to make type-checking lazier we could also have `_module.check = false`
