From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: keep nspawn notify socket drained after boot
Date: Mon, 22 Jun 2026 13:16:02 +0000
Message-ID: <533429.rc3452483750@nixpkgs.nixlore.dev>
In-Reply-To: <533429.patch.be55bcfa502f@nixpkgs.nixlore.dev>
References: <533429@nixpkgs.nixlore.dev> <533429.patch.be55bcfa502f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533429#discussion_r3452483750
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1510,43 +1517,75 @@ def release(self) -> None:
> [...]
> +        `READY=1` on every `systemctl daemon-reexec` (the same Manager. Reexecute
> +        that switch-to-configuration issues on a systemd change). If nothing
> +        reads the socket, its receive buffer fills and PID 1 blocks in
> +        `sendmsg()` to NOTIFY_SOCKET while re-executing -- it never finishes
> +        re-initializing, and every later `systemctl` call inside the container
> +        hangs or fails with `Transport endpoint is not connected`. This is the
> +        nspawn analogue of the host draining the notify socket. QEMU has no such
> +        socket, so is unaffected.

```suggestion
        hangs or fails with `Transport endpoint is not connected`.
```
