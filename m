From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_7_2: init at 7.2
Date: Mon, 17 Aug 2026 10:59:03 +0000
Message-ID: <553583.rc3795765553@nixpkgs.nixlore.dev>
In-Reply-To: <553583.patch.5c6681a09d4c@nixpkgs.nixlore.dev>
References: <553583@nixpkgs.nixlore.dev> <553583.patch.5c6681a09d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553583#discussion_r3795765553
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -366,6 +366,10 @@ in
>            "hid_corsair"
>  
>          ]
> +        ++ optionals (versionAtLeast kernel.version "7.2") [
> +          # xhci-pci defers AMD 800-series chipset controllers to this driver.
> +          "xhci_pci_prom21"

Seems sensible to add this, I found it because my keyboard wasn't working on initrd.
