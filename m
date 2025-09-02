From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Tue, 02 Sep 2025 10:57:33 +0000
Message-ID: <437667.rc2315729075@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2313901534@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2313901534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2315729075
X-GitHub-Login: KFearsoff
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

Previously, it would start multiple instances listening on Unix sockets (after all, while they do share `RuntimeDirectory` at `/run/anubis`, the socket names were different!), but when any of the instances was restarted, the entire `RuntimeDirectory` was killed, along with all of the sockets in it. So all of the existing instances would return 5XX errors because they can't connect to their sockets, and the only socket would be from the restarted service (because the socket is created on Anubis start).

I think it makes sense to test if this still applies, because that was the original issue, but I don't think it's a blocker.
