From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Wed, 15 Apr 2026 13:45:29 +0000
Message-ID: <453305.rc3086924154@nixpkgs.nixlore.dev>
In-Reply-To: <453305.rc3077932425@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev> <453305.rc3077932425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#discussion_r3086924154
X-GitHub-Login: Ma27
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

Correct. I feel like that's not a sufficiently big deal given this code-path is only reached when turning on debugging features, the code seems easier to follow (to me at least) with the `key=len` thing rather than precomputing all the lengths up-front and re-use them twice and finally, we can't have large data in there anyways since other parts of the test-driver are not designed for that: https://github.com/NixOS/nixpkgs/issues/488423

So my preference would be to just accept that.
