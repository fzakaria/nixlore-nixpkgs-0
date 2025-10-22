From: "hfxbse" <hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation: nixos-container fails to start with private users enabled when build as VM
Date: Wed, 22 Oct 2025 17:28:07 +0000
Message-ID: <451167.c3433437846@nixpkgs.nixlore.dev>
In-Reply-To: <451167@nixpkgs.nixlore.dev>
References: <451167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451167#issuecomment-3433437846
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized the Nix store [defaults to read-only when using an image disk](https://github.com/NixOS/nixpkgs/blob/f0d0bf4f6245385a5cb054e708d23ae9ce8cffb6/nixos/modules/virtualisation/qemu-vm.nix#L729). Making it [writable introduces the overlayfs again](https://github.com/NixOS/nixpkgs/blob/f0d0bf4f6245385a5cb054e708d23ae9ce8cffb6/nixos/modules/virtualisation/qemu-vm.nix#L727).

As a result we either can have a failing containers or a read-only Nix store for the whole VM. The latter would fit my use-case better as I use the VM build to validate my configuration before applying it to my machines. However, I do not feel like the default behavior is for me to decide. I am fine either way as long as the behavior is documented.
