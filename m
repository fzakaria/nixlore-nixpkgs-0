From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 11:00:50 +0000
Message-ID: <478109.rc2736103478@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720660277@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720660277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2736103478
X-GitHub-Login: kmein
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

systemd merely safety-checks whether `/etc/os-release` exists in the container directory, before booting up an nspawn container inside it.
This is to prevent trying to boot things that are not Linux systems:

https://github.com/systemd/systemd/blob/4afd7808feba81af8b9ba2b24d0dbb1c27d13e0d/src/basic/os-util.c#L178

I guess we could also set `$SYSTEMD_NSPAWN_CHECK_OS_RELEASE=0` instead of creating the file.

> `$SYSTEMD_NSPAWN_CHECK_OS_RELEASE=0` — if set, do not fail when trying to boot an OS tree without an `os-release` file (useful when trying to boot a container with empty `/etc/` and bind-mounted `/usr/`)
[ENVIRONMENT](https://systemd.io/ENVIRONMENT/)

What's your opinion on setting that option?
