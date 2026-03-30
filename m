From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: exclude aes_generic module for kernel >=7.0
Date: Mon, 30 Mar 2026 19:49:40 +0000
Message-ID: <501802.rc3011867219@nixpkgs.nixlore.dev>
In-Reply-To: <501802.patch.21f2ca90094c@nixpkgs.nixlore.dev>
References: <501802@nixpkgs.nixlore.dev> <501802.patch.21f2ca90094c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501802#discussion_r3011867219
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1126,13 +1128,41 @@ in
> [...]
>      # actually, sbp2 driver is the one enabling the DMA attack, but this needs to be tested
>      boot.blacklistedKernelModules = optionals luks.mitigateDMAAttacks [
>        "firewire_ohci"
>        "firewire_core"
>        "firewire_sbp2"
>      ];
>  
> +    boot.initrd.luks.cryptoModules = [

I believe this changes the semantics compared to the previous `default` due to differing override priorities, so this breaks override compatibility.
