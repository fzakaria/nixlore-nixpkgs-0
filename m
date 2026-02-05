From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 05 Feb 2026 10:28:59 +0000
Message-ID: <478109.rc2768228361@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2768228361
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -94,25 +104,95 @@ def __init__(
> [...]
> +                        break
> +            else:
> +                Path("/sys/fs/cgroup").mkdir(parents=True, exist_ok=True)
> +                subprocess.run(
> +                    ["mount", "-t", "cgroup2", "none", "/sys/fs/cgroup"], check=True
> +                )
> +
> +        # ensure /etc/os-release exists

```suggestion
        # systemd-nspawn requires that /etc/os-release exists
        # It supports SYSTEMD_NSPAWN_CHECK_OS_RELEASE=0, but that
        # would try to "fix" it by bind mounting, which is worse.
```
