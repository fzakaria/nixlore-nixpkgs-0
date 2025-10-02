From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Thu, 02 Oct 2025 02:37:06 +0000
Message-ID: <437667.rc2396466945@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2313901534@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2313901534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2396466945
X-GitHub-Login: nullcubee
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

I don't think this is super relevant at the moment but just to clarify:

> The test used to pass but it was not correctly setup : the instance unix-upstream were sharing the same BIND and METRICS_BIND by relying on the default option

previously the `BIND` and `METRICS_BIND` options were set based off of the instance name, so it would have been `/run/anubis/anubis.sock and` `/run/anubis/anubis-unix-upstream.sock`.

> The only unix socket configured was TARGET

That was where the final HTML file was being hosted, so:

1. Connection comes in to `unix.localhost`
2. Nginx sends to `/run/anubis/anubis-unix-upstream.sock`
3. Anubis does checks
4. Anubis sends connection to `/run/nginx/nginx.sock`
5. HTML file is served

That's my understanding at least. This was to test that using unix sockets on both sides of anubis works correctly. 

Apologies if this was already understood!

I think adding a quick sanity test/check to make sure that restarting one instance doesn't kill the others would be a good idea, especially since that is what this PR is trying to address in the first place.
