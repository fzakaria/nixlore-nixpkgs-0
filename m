From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphical nixos tests on darwin
Date: Thu, 24 Sep 2026 16:20:19 +0000
Message-ID: <564419.rc4095872487@nixpkgs.nixlore.dev>
In-Reply-To: <564419.rc4070254110@nixpkgs.nixlore.dev>
References: <564419@nixpkgs.nixlore.dev> <564419.rc4070254110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564419#discussion_r4095872487
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -258,7 +258,7 @@ in
>          # If needed, this can still be turned off.
>          virtualisation.qemu.enableSharedMemory = lib.mkDefault isLinux;
>          # Needed for screenshots to work (in e.g `nixosTests.login`)
> -        virtualisation.qemu.options = lib.optionals (isLinux && isAarch64) [
> +        virtualisation.qemu.options = lib.optionals pkgs.stdenv.hostPlatform.isAarch64 [

Your linked PR touches **two** separate but related pieces: 1) `qemu-vm.nix` - removing the default `virtio-gpu-pci` for `build.vm` case - so you can run a VM without a GPU, or, in your case, with a different GPU flavor; 2) test driver - to keep test framework _contract_ intact - all NixOS test VMs should get a GPU, in case they need to screenshot or OCR. (Your first attempt to merge the change was reverted because you broke the test contract.)

---

**For aarch64 guests, _the_ GPU to have is "virtio-gpu-pci".**

Please read the qemu docs for ARM architecture: https://www.qemu.org/docs/master/system/arm/virt

```
Graphics output is available, but unlike the x86 PC machine types there is no default display device
enabled: you should select one from the Display devices section of “-device help”. The recommended
option is virtio-gpu-pci; this is the only one which will work correctly with KVM. You may also need to
ensure your guest kernel is configured with support for this; see below.
```

(Side note: I don't know why it claims that this is the ONLY option that will work with KVM - your own flake config suggests that at the very least there's an alternative that would also work. Please see below.)

Virtio GPU has flavors described in: https://www.qemu.org/docs/master/system/devices/virtio/virtio-gpu.html

I assume virGL flavor requires access to host accelerated GL implementation to work. We cannot assume it available. Unless you want to make an argument that `-gl` is the right flavor _for NixOS tests_ and we can impose additional hardware requirements on `nixos-test` enabled builders? If not, then the right device is what we *already* add to `aarch64` NixOS test machines (except in the cross-corner case I address.)
