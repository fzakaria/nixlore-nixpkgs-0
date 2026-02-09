From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 09 Feb 2026 18:23:49 +0000
Message-ID: <478109.rc2783966049@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2768346766@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2768346766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2783966049
X-GitHub-Login: Ma27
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

Oh right. This is a nix sandbox thing though, you cannot create suid binaries in there.

EDIT: with that being said, I think we should have a "limitations" page in the manual adding stuff like this or the MountAPIVFS issue.
