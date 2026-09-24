From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphical nixos tests on darwin
Date: Thu, 24 Sep 2026 20:08:50 +0000
Message-ID: <564419.rc4097985792@nixpkgs.nixlore.dev>
In-Reply-To: <564419.rc4070254110@nixpkgs.nixlore.dev>
References: <564419@nixpkgs.nixlore.dev> <564419.rc4070254110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564419#discussion_r4097985792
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

There are probably ways to improve the commit message etc, but I don't have mental energy to engage with this discussion anymore. I think the PR is fine as it stands.
