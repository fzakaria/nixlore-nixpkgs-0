From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphical nixos tests on darwin
Date: Thu, 24 Sep 2026 15:30:47 +0000
Message-ID: <564419.rc4095390537@nixpkgs.nixlore.dev>
In-Reply-To: <564419.rc4070254110@nixpkgs.nixlore.dev>
References: <564419@nixpkgs.nixlore.dev> <564419.rc4070254110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564419#discussion_r4095390537
X-GitHub-Login: doronbehar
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

> What may have been lost in the discussion is that this has nothing to do with merely being "capable of emulating an aarch64-linux guest system on an x86_64-linux host system."

Thanks for clarifying that.

> This is what the second commit fixes: it forces an emulated `aarch64-linux` NixOS test to allocate a proper GPU.

I'm just worried that this 2nd commit won't use a truly proper GPU. Note the difference in the `-device` argument you suggest to add here and what I add in [my setup](https://gitlab.com/doronbehar/nixos-configs/-/blob/1b987f69cf2df33ebde950ed4aa95bf9b7fb5ac4/flake.nix#L196-199). It was a pretty delicate experience to realize that multiple `-device virtio-gpu-*` arguments make my emulated window manager not detect the GPU, and that I need the `-device virtio-gpu-gl-pci` argument only, and not the `-device virtio-gpu-pci` argument.

I am not sure that you or I have enough experience to accurately predict what `-device virtio-gpu-*` argument is proper in a cross architecture emulation situation. That's why I think it is best left for the user who plays with cross architecture emulation to decide.

> For an `aarch64-linux` test guest, the framework must explicitly pass `-device virtio-gpu-pci`. That choice should depend on the _emulated guest_ architecture, not on the architecture of the _machine running qemu_.

I'm also not convinced of this statement. Do you have evidence for this you can deduct from the QEMU docs? or something more solid?

> It also does not affect ordinary `system.build.vm` usage outside the test framework.

What exactly is "ordinary `system.build.vm` usage? The fact I had to write https://github.com/NixOS/nixpkgs/pull/527511 in order for my `x86_64-linux`-emulating-`aarch64-linux` setup to work, makes me believe that this 2nd commit you suggest here, _is_ relevant to usages outside the testing framework.
