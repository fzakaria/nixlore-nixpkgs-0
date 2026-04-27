From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: Add Canokey and Ceph support by default in the full QEMU package
Date: Mon, 27 Apr 2026 15:52:31 +0000
Message-ID: <514045.rc3148564272@nixpkgs.nixlore.dev>
In-Reply-To: <514045.rc3148473360@nixpkgs.nixlore.dev>
References: <514045@nixpkgs.nixlore.dev> <514045.rc3148473360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514045#discussion_r3148564272
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-luks-fido2.nix b/nixos/tests/systemd-initrd-luks-fido2.nix
> @@ -1,14 +1,11 @@
> [...]
>    ...
>  }:
>  {
>    name = "systemd-initrd-luks-fido2";
>  
> -  qemu.package = hostPkgs.qemu_test.override { canokeySupport = true; };
> -
> +  # Non minimal QEMU contains Canokey by default now.

To prevent a user who remembers that Canokey has been excluded for a long time to add back an override or to help a user who is seeing a breakage to do the right thing. It's mostly a hint.
