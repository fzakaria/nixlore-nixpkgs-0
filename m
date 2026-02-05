From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 05 Feb 2026 10:36:09 +0000
Message-ID: <478109.rc2768272375@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720660277@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720660277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2768272375
X-GitHub-Login: roberth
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

This `/etc/os-release` setup could perhaps be generalized to the application of a "root image" or something along those lines.
I don't know what that would look like. I'm not familiar with the ecosystem around systemd-nspawn.
