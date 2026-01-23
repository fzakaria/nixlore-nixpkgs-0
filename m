From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 11:07:26 +0000
Message-ID: <478109.rc2720763711@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2720763711
X-GitHub-Login: Ma27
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

This part feels pretty brittle given that the getty welcome line is defined as `<<< Welcome to ${config.system.nixos.distroName} ${config.system.nixos.label}` and I've seen a bunch of NixOS derivatives making use of that.

I'd be quite surprised if systemd has no way to signal the machine's state from nspawn tbh.
