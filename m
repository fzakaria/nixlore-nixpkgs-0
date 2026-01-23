From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 10:35:37 +0000
Message-ID: <478109.rc2720660277@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2720660277
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -112,10 +121,75 @@ def __init__(
> [...]
> +                Path("/sys/fs/cgroup").mkdir(parents=True, exist_ok=True)
> +                subprocess.run(
> +                    ["mount", "-t", "cgroup2", "none", "/sys/fs/cgroup"], check=True
> +                )
> +
> +        # ensure /etc/os-release exists
> +        if not os.path.isfile("/etc/os-release"):
> +            subprocess.run(["touch", "/etc/os-release"], check=True)

This is happening in the host, right?
Have you checked if systemd is actually OK with this file being empty?
