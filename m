From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:51:58 +0000
Message-ID: <478109.rc2672906151@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2672906151
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -94,25 +104,95 @@ def __init__(
> [...]
> +
> +        # ensure /etc/machine-id exists and is non-empty
> +        if (
> +            not os.path.isfile("/etc/machine-id")
> +            or os.path.getsize("/etc/machine-id") == 0
> +        ):
> +            subprocess.run(
> +                ["systemd-machine-id-setup"], check=True

The subprocess.run call to set up /etc/machine-id uses "systemd-machine-id-setup" without a full path. This could be a security concern if the PATH is manipulated. Consider using an absolute path or lib.getExe to ensure the correct binary is called.
```suggestion
                ["/usr/bin/systemd-machine-id-setup"], check=True
```
