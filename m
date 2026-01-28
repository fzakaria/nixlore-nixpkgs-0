From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 13:36:18 +0000
Message-ID: <478109.rc2736675178@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720763711@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720763711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2736675178
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1421,3 +1409,174 @@ def switch_root(self) -> None:
> [...]
> +
> +            systemd_nspawn_pid_prefix = "systemd-nspawn's PID is "
> +            if line.startswith(systemd_nspawn_pid_prefix):
> +                systemd_nspawn_pid = int(line.removeprefix(systemd_nspawn_pid_prefix))
> +
> +            if (
> +                line.startswith("systemd[1]: Startup finished in")
> +                or "Welcome to NixOS" in line

If we pass `--notify-ready=yes` to the `systemd-nspawn` invocation, then we can set a `NOTIFY_SOCKET` and read from that.

Once the systemd inside has started, it will send `X_NSPAWN_LEADER_PID=<PID>` to the socket, and once startup is complete, it will send `READY=1`. (Readiness will only be signaled at the correct time if `--notify-ready=yes` has been passed. Otherwise the READY signal will come too early.)

The problem is that we don't want to block the whole driver main thread waiting for `READY` messages from each container. Or we run each machine in a different thread?
