From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-psw: 2.27 -> 2.29; nixos/aesmd: update
Date: Thu, 09 Jul 2026 18:50:23 +0000
Message-ID: <524479.c4928476215@nixpkgs.nixlore.dev>
In-Reply-To: <524479@nixpkgs.nixlore.dev>
References: <524479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524479#issuecomment-4928476215
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks! Tested and LGTM

> I tested on an Azure DCsv3 host (Standard_DC4s_v3): it installs on NixOS under QEMU (enclave operation itself is unverified there, since SGX isn't available under QEMU), and I confirmed enclave build and startup on Azure Ubuntu with Determinate Nix.

FWIW, you can use something like [nix-community/nixos-anywhere](https://github.com/nix-community/nixos-anywhere) to "infect" the Azure VM with NixOS, since running NixOS in a QEMU VM (inside the Azure VM) won't test the SGX hardware. Or if you don't mind something more involved, you can bake your own NixOS VM disk image using something like `nixos/modules/virtualisation/azure-image.nix` and deploy new VMs with that NixOS image.

Either way, this will let you test `aesmd` against real hardware and test that remote attestation is working.
