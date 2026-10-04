From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Sun, 04 Oct 2026 23:23:58 +0000
Message-ID: <563416.rc4179759906@nixpkgs.nixlore.dev>
In-Reply-To: <563416.rc4170234851@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev> <563416.rc4170234851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#discussion_r4179759906
X-GitHub-Login: booxter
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

Perhaps, but I don't know how to make use of it automatically since eval is not tied to daemon configuration. We could expose a passthru attribute to choose the desired mode perhaps?.. I'll drop this comment but if you think it's something worth pursuing, feel free.
