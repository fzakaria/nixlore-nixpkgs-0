From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 08 Feb 2026 18:57:19 +0000
Message-ID: <478109.rc2779671087@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720763711@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720763711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2779671087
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

> The problem is that we don't want to block the whole driver main thread waiting for READY messages from each container. Or we run each machine in a different thread?

I think I'd prefer this since that would make the code-path we're discussing here far more robust.

What are the others thinking?
