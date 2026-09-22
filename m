From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphical nixos tests on darwin
Date: Tue, 22 Sep 2026 09:36:44 +0000
Message-ID: <564419.rc4070254110@nixpkgs.nixlore.dev>
In-Reply-To: <564419.patch.0f6944200e01@nixpkgs.nixlore.dev>
References: <564419@nixpkgs.nixlore.dev> <564419.patch.0f6944200e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564419#discussion_r4070254110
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

On a 2nd thought, I'm not sure this is correct. Are you sure that the 2nd commit is needed? Could you please verify it again? Does `pkgs` refer here to the guest's `pkgs`? Maybe it'd be nice to affirm this and write a comment stating the above.
