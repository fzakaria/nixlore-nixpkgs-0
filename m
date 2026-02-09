From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 09 Feb 2026 15:49:20 +0000
Message-ID: <478109.rc2783381901@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2768346766@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2768346766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2783381901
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

Just found out that switching won't be supported in nspawn containers at all because the  `switch-to-configuration` script tries to create SUID/SGID wrappers. systemd-nspawn does not allow this.

```
Feb 09 15:47:36 c systemd[1]: Starting Create SUID/SGID Wrappers...
Feb 09 15:47:36 c suid-sgid-wrappers-start[384]: chmod: changing permissions of '/run/wrappers/wrappers.Xpn4bDpQ6w/chsh': Operation not permitted
Feb 09 15:47:36 c systemd[1]: suid-sgid-wrappers.service: Main process exited, code=exited, status=1/FAILURE
Feb 09 15:47:36 c systemd[1]: suid-sgid-wrappers.service: Failed with result 'exit-code'.
Feb 09 15:47:36 c systemd[1]: Failed to start Create SUID/SGID Wrappers.
```

I reckon we should prohibit defining `specialisations` for nspawn containers: fd2373701394
