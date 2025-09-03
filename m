From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Wed, 03 Sep 2025 04:19:22 +0000
Message-ID: <437667.rc2317715442@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2313901534@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2313901534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2317715442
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

The test used to pass but it was not correctly setup : the instance with the empty name and the instance `unix-upstream` were sharing the same `BIND` and `METRICS_BIND` by relying on the default option. The only unix socket configured was `TARGET` but it has nothing to do with the runtime directory of the instance.  
Without the fix, if you change the filename of `"unix-upstream".settings.BIND` and set it accordingly in nginx, the test should fail.  
Actually the tests could have captured it by returning a specific value per instance and asserting it.  
I'm fine adding restart(s) in the test but I'm not sure it really adds value.
