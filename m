From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Thu, 24 Sep 2026 08:40:07 +0000
Message-ID: <563416.rc4091585436@nixpkgs.nixlore.dev>
In-Reply-To: <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev> <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#discussion_r4091585436
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nspawn-in-qemu.nix b/nixos/lib/testing/nspawn-in-qemu.nix
> @@ -0,0 +1,55 @@
> [...]
> +  config,
> +  hostPkgs,
> +  lib,
> +  ...
> +}:
> +let
> +  runInQemu = (
> +    # Could it be useful on linux without `uid-range` builders?..

Very interesting thought but might not fly well with the standard qemu ram settings. Also, a customer runs their CUDA tests in containers and then defaulting to running in a VM would hurt. Maybe there is a sensible way to make this configurable with good increased vm ram defaults. Something for another pr of course.
