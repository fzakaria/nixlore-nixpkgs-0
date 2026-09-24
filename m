From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphical nixos tests on darwin
Date: Thu, 24 Sep 2026 11:09:48 +0000
Message-ID: <564419.rc4092895190@nixpkgs.nixlore.dev>
In-Reply-To: <564419.rc4070254110@nixpkgs.nixlore.dev>
References: <564419@nixpkgs.nixlore.dev> <564419.rc4070254110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564419#discussion_r4092895190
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

> > For reference, in my [`nixos-configs`](https://gitlab.com/doronbehar/nixos-configs), I use a Nixpkgs without the change here of course, and I _am_ capable of emulating an `aarch64-linux` guest system on an `x86_64-linux` host system.
>
> Is your `aarch64-linux` machine GPU enabled and requires the GPU to operate?

I think this is not relevant and you didn't understand me. What I tried to say is that my personal nix flake defines a nixos system, and I _am_ capable of launching an aarch64-linux VM guest system from a x86_64-linux host system.

> But without the fix:

Also, what makes me feel we are in a misunderstanding, is the fact I tried to comment only on the _2nd_ commit that pleads the `hostPkgs` is not the same as `pkgs` - not the whole PR. The Web UI shows the review comment as if it comments the whole change this PR introduces for the line above, not only the 2nd commit's change.

> I don't see a test in the tree that would force `aarch64-linux` for the target VM that we could run as-is on a `x86_64-linux`.

Well of course Nixpkgs doesn't have such a test - I don't understand what kind of a scenario are you trying to contemplate. Could you please share what experience you had in your real life that caused you to open this PR?
