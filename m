From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: RANDOMIZE_KSTACK_OFFSET_DEFAULT=y
Date: Tue, 28 Apr 2026 20:10:52 +0000
Message-ID: <514525.rc3156886491@nixpkgs.nixlore.dev>
In-Reply-To: <514525.rc3156770728@nixpkgs.nixlore.dev>
References: <514525@nixpkgs.nixlore.dev> <514525.rc3156770728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514525#discussion_r3156886491
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -866,6 +866,15 @@ let
> [...]
> +      # Randomize kernel stack offset on syscall entry to make stack address dependent
> +      # attacks harder, supported since 5.13.
> +      # Only default enabled on AArch64 from 7.1 due to perf issues prior to that release
> +      # that were resolved in "randomize_kstack: Maintain kstack_offset per task"
> +      RANDOMIZE_KSTACK_OFFSET_DEFAULT = lib.mkIf (
> +        with stdenv.hostPlatform;
> +        (lib.versionAtLeast version "5.13" && !isAarch64) || (lib.versionAtLeast version "7.1" && isAarch64)
> +      ) yes;

I think either way is fine and this file is already a mess, just do the more readable thing.
