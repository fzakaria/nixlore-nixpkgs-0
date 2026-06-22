From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: keep nspawn notify socket drained after boot
Date: Mon, 22 Jun 2026 13:26:56 +0000
Message-ID: <533429.rc3452555167@nixpkgs.nixlore.dev>
In-Reply-To: <533429.patch.4a9210e1ec3e@nixpkgs.nixlore.dev>
References: <533429@nixpkgs.nixlore.dev> <533429.patch.4a9210e1ec3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533429#discussion_r3452555167
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nspawn-daemon-reexec-dbus.nix b/nixos/tests/nspawn-daemon-reexec-dbus.nix
> @@ -0,0 +1,119 @@
> [...]
> +# in-container `systemctl` hanging / returning the bus error, not as the driver
> +# losing its connection. Every in-container call is bounded with `timeout` so a
> +# wedged bus fails fast instead of hanging the run.
> +{ ... }:
> +{
> +  name = "nspawn-daemon-reexec-dbus";
> +
> +  # nspawn tests need uid-range / /dev/net/tun, not available on Hydra by

Shouldn't `/dev/net` only be required if you mix containers and VMs in a test?
