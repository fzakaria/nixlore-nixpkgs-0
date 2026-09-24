From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Thu, 24 Sep 2026 08:43:28 +0000
Message-ID: <563416.rc4091611793@nixpkgs.nixlore.dev>
In-Reply-To: <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev> <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#discussion_r4091611793
X-GitHub-Login: tfc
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

hmm happy to see that this works, but did you try running a VM directly like e.g. in the scenarios where images are created in VMs? this way we wouldn't have to run a python shell that executes a vm that runs another python shell.
