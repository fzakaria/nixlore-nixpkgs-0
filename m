From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: keep nspawn notify socket drained after boot
Date: Mon, 22 Jun 2026 15:32:19 +0000
Message-ID: <533429.rc3453504121@nixpkgs.nixlore.dev>
In-Reply-To: <533429.rc3452550457@nixpkgs.nixlore.dev>
References: <533429@nixpkgs.nixlore.dev> <533429.rc3452550457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533429#discussion_r3453504121
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nspawn-daemon-reexec-dbus.nix b/nixos/tests/nspawn-daemon-reexec-dbus.nix
> @@ -0,0 +1,119 @@
> [...]
> +#
> +# The driver transport is `nsenter` into the container's systemd leader PID, not
> +# the in-container bus (NspawnMachine._execute,
> +# nixos/lib/test-driver/src/test_driver/machine/__init__.py). `daemon-reexec`
> +# keeps that PID, so the transport survives and the bug surfaced as the
> +# in-container `systemctl` hanging / returning the bus error, not as the driver
> +# losing its connection. Every in-container call is bounded with `timeout` so a
> +# wedged bus fails fast instead of hanging the run.

thanks - i trimmed it now
