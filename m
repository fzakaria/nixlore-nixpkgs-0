From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Mon, 01 Sep 2025 16:55:31 +0000
Message-ID: <437667.rc2314352949@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2313901534@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2313901534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2314352949
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/anubis.nix b/nixos/tests/anubis.nix
> @@ -81,39 +162,62 @@
> [...]
> -    machine.fail('cat /run/current-system/etc/systemd/system/anubis-tcp.service | grep "USER_DEFINED_INSTANCE"')
> +        # Instance-specific user-specified environment variables.
> +        machine.succeed('cat /run/current-system/etc/systemd/system/anubis.service | grep "USER_DEFINED_INSTANCE"')
> +        machine.fail('cat /run/current-system/etc/systemd/system/anubis-tcp.service | grep "USER_DEFINED_INSTANCE"')
>  
> -    # Make sure defaults don't overwrite themselves
> -    machine.succeed('cat /run/current-system/etc/systemd/system/anubis.service | grep "DIFFICULTY=5"')
> -    machine.succeed('cat /run/current-system/etc/systemd/system/anubis-tcp.service | grep "DIFFICULTY=3"')

Previously the module wouldn't start multiple instances listening on unix sockets (or maybe they would start but wouldn't be functional?).  
I'm fine adding a restart but I believe we're kinda already covered, wdyt?  
For me it doesn't hurt, but I'm new to contributions to nixpkgs, especially `nixos/tests` and I don't know what's expected.
