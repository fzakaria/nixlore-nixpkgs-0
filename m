From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 10 Feb 2026 14:44:17 +0000
Message-ID: <478109.rc2788387209@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2768346766@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2768346766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2788387209
X-GitHub-Login: kmein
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

I have been working on such a page over at the docs PR https://github.com/NixOS/nixpkgs/pull/479968.
