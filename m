From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 05 Feb 2026 10:49:51 +0000
Message-ID: <478109.rc2768357043@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2768346766@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2768346766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2768357043
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1296,3 +1371,214 @@ def switch_root(self) -> None:
> [...]
> +        self.start()
> +
> +        container_pid = self.get_systemd_process
> +        nsenter = shutil.which("nsenter")
> +        assert nsenter is not None
> +
> +        # Pull in /etc/profile, and some shell sanity.
> +        command = f"set -eo pipefail; source /etc/profile; set -u; {command}"

Reloading `/etc/profile` results in a substantial difference between nspawn and qemu when a test uses switching.
If not changed, it must be documented.
