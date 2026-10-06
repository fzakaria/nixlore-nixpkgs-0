From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Tue, 06 Oct 2026 19:09:13 +0000
Message-ID: <563416.rc4199405926@nixpkgs.nixlore.dev>
In-Reply-To: <563416.rc4091611793@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev> <563416.rc4091611793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#discussion_r4199405926
X-GitHub-Login: Ma27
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

fwiw I also prefer this approach, I'd expect that we'd break more assumptions if we change the entire virtualisation backend.
