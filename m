From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphical nixos tests on darwin
Date: Thu, 24 Sep 2026 19:48:53 +0000
Message-ID: <564419.rc4097791566@nixpkgs.nixlore.dev>
In-Reply-To: <564419.rc4070254110@nixpkgs.nixlore.dev>
References: <564419@nixpkgs.nixlore.dev> <564419.rc4070254110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564419#discussion_r4097791566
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

Oh I forgot that we are talking about `nixos/lib/testing/driver.nix` and not `nixos/modules/virtualisation/qemu-vm.nix`

Also I sort of missed the fact that `pkgs` is the guest's `pkgs`, which also made this discussion slightly longer then it should have been.

I just realized, that my `nixos/lib/testing/driver.nix` changes in https://github.com/NixOS/nixpkgs/pull/527511 were simply incorrect. I think this PR could be made clearer, also for future readers of it, if we'd actually _do_ squash it to 1 commit, and frame it as a pure fixup to https://github.com/NixOS/nixpkgs/pull/527511 :

```
nixos/test-driver: fix GPU Qemu argument condition

In 48995a6ef97c08b338838cb37578ef0aa0b46fd9 (#527511), the `isLinux`
and `isAarch64` condition were taken from the `hostPkgs`, and not the
guest system's `pkgs`.

Graphical NixOS tests on aarch64-darwin work with this commit thanks
to the removed `isLinux` argument, and the `isAarch64` argument should
be taken from the guest's OS, per [qemu's docs][1]:

> The recommended option is virtio-gpu-pci; this is the only one which
> will work correctly with KVM. You may also need to ensure your guest
> kernel is configured with support for this;

[1]: https://www.qemu.org/docs/master/system/arm/virt
```
