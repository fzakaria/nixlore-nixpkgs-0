From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphical nixos tests on darwin
Date: Thu, 24 Sep 2026 14:53:33 +0000
Message-ID: <564419.rc4095011787@nixpkgs.nixlore.dev>
In-Reply-To: <564419.rc4070254110@nixpkgs.nixlore.dev>
References: <564419@nixpkgs.nixlore.dev> <564419.rc4070254110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564419#discussion_r4095011787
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

I do understand that you have no issue with the first commit. I’m reading your comments and replying only in the context of the second commit.

---

I didn’t have a specific _real-life_ experience that caused me to create the _second_ commit. It resulted from examining the code while fixing graphical NixOS tests on Darwin. It doesn't make the second commit wrong. But I will agree that the bug it addresses is a corner case. (Practically, it affects someone trying to test graphical `aarch64-linux`-only software without access to a `aarch64-linux` machine.)

What may have been lost in the discussion is that this has nothing to do with merely being "capable of emulating an aarch64-linux guest system on an x86_64-linux host system." It also does not affect ordinary `system.build.vm` usage outside the test framework.

Since the GPU default was removed from `qemu-vm.nix`, ordinary NixOS VMs must _opt into_ a GPU. The NixOS test framework, however, intentionally supplies a GPU _automatically_ because graphical tests _may_ need it for screenshots and OCR.

For an `x86_64-linux` test guest, the GPU is qemu's implicit `-vga std`. For an `aarch64-linux` test guest, the framework must explicitly pass `-device virtio-gpu-pci`. That choice should depend on the _emulated guest_ architecture, not on the architecture of the _machine running qemu_.

Currently, an `aarch64-linux` NixOS test receives the required GPU **only** when the qemu runner also happens to be aarch64. When the same guest is emulated on an `x86_64-linux` runner, it receives no GPU, so graphical assertions fail.

This is what the second commit fixes: it forces an emulated `aarch64-linux` NixOS test to allocate a proper GPU.

---

Practically, I don't care as much about the second commit. (It's just "the right thing to do" situation.) I can spin it off of this PR if it makes the first commit merge expediently. Seems like a chore though. Let me know.
