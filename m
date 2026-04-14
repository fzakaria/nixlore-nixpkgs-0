From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Tue, 14 Apr 2026 07:55:55 +0000
Message-ID: <453305.rc3077932425@nixpkgs.nixlore.dev>
In-Reply-To: <453305.patch.1987c483d8ee@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev> <453305.patch.1987c483d8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#discussion_r3077932425
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -272,18 +341,28 @@ def subtest(name: str) -> Iterator[None]:
> [...]
> +        if self.machines:
> +            print("SSH backdoor enabled, the machines can be accessed like this:")
>              print(
> -                f"    {name}:{spaces}{Style.BRIGHT}{machine.ssh_backdoor_command(index)}{Style.RESET_ALL}"
> +                f"{Style.BRIGHT}Note:{Style.RESET_ALL} this requires {Style.BRIGHT}systemd-ssh-proxy(1){Style.RESET_ALL} to be enabled (default on NixOS 25.05 and newer)."
> +            )
> +            longest_name = len(
> +                max((machine.name for machine in self.machines), key=len)

this is not important as we're not operating on much data, but aren't we calculating string lengths here twice?

i'd suggest `max(len(m.name) for m in self.machines))`
