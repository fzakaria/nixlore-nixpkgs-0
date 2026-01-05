From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 05 Jan 2026 10:09:20 +0000
Message-ID: <470248.rc2660963495@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2639677221@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2639677221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2660963495
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +        Command line arguments to pass to the init process (likely systemd).
> +        Useful for debugging.
> +      '';
> +    };
> +
> +    virtualisation.rootDir = lib.mkOption {
> +      type = types.str;
> +      default = "./${config.system.name}-root";

The QEMU disk image lands in `./` by default as well: https://github.com/NixOS/nixpkgs/blob/4978a37c9ff1809794c12f915afcb6d6313ed4e5/nixos/modules/virtualisation/qemu-vm.nix#L423-L425
The _test-driver_ later stores the VM state in a temporary directory:
https://github.com/NixOS/nixpkgs/blob/081f26a7ecd0a6f847221c72f2cf5dbf46fc81cc/nixos/lib/test-driver/src/test_driver/machine/__init__.py#L278

`tmp_dir` is initialized like this:

https://github.com/NixOS/nixpkgs/blob/8664b1882941502efc6dfc19cf5d5b00f592a69e/nixos/lib/test-driver/src/test_driver/driver.py#L38-L53
