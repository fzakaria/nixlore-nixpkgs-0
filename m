From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: 0-unstable-2023-06-06 -> 0-unstable-2026-03-24, unbreak
Date: Mon, 13 Apr 2026 13:29:23 +0000
Message-ID: <504226.rc3073302738@nixpkgs.nixlore.dev>
In-Reply-To: <504226.patch.7272b6ad4d63@nixpkgs.nixlore.dev>
References: <504226@nixpkgs.nixlore.dev> <504226.patch.7272b6ad4d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504226#discussion_r3073302738
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-luks-fido2.nix b/nixos/tests/systemd-initrd-luks-fido2.nix
> @@ -1,11 +1,13 @@
> [...]
>  {
>    name = "systemd-initrd-luks-fido2";
>  
> -  meta = {
> -    # `canokey-qemu` is marked broken.
> -    broken = true;
> -  };
> +  qemu.package = hostPkgs.qemu_test.override { canokeySupport = true; };

I moved the `qemu.package` to where I intended to mean for it to land, at test scope rather than node scope, since it affects all nodes and requires no `lib.mkForce`.
