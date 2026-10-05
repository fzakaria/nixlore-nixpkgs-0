From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Mon, 05 Oct 2026 00:09:14 +0000
Message-ID: <563416.rc4179878176@nixpkgs.nixlore.dev>
In-Reply-To: <563416.rc4091611793@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev> <563416.rc4091611793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#discussion_r4179878176
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nspawn-in-qemu.nix b/nixos/lib/testing/nspawn-in-qemu.nix
> @@ -0,0 +1,55 @@
> [...]
> +      ''
> +        import shutil
> +
> +        runner.start()
> +        runner.succeed(
> +            "${lib.getExe config.driver} -o ${lib.escapeShellArg sharedDir} 2>&1 "
> +            "| tee /dev/console >/dev/null",
> +            timeout=None,

I did not try before you asked. I tried now. It looks like `runInLinuxVM` assumes virtiofs and kvm, so to make it darwin-aware, we would need to refactor `pkgs/build-support/vm/default.nix` quite a lot. Not sure that's acceptable.

We could instead try to refactor `runInLinuxVM` to utilize `vm.nix` that already handles these platform differences. But it also brings a lot of baggage; we could extract common code from `vm.nix` into `qemu-common.nix` and use it there, but I suspect it won't look pretty.

So I'd prefer to reuse the existing machinery.
