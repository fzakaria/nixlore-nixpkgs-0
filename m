From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart.nix: mounting partitions on boot times out
Date: Wed, 12 Nov 2025 18:09:15 +0000
Message-ID: <460963.c3523261174@nixpkgs.nixlore.dev>
In-Reply-To: <460963@nixpkgs.nixlore.dev>
References: <460963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460963#issuecomment-3523261174
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you just need to inlcude the necessary kernel modules to boot off of a USB stick:

```nix
boot.initrd.availableKernelModules = [
    "xhci_pci"
    "usb_storage"
];
```

If not, please provide some logs for further debugging.
