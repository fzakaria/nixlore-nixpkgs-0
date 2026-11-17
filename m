From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] VM tests for Archlinux
Date: Tue, 17 Nov 2026 00:45:52 +0000
Message-ID: <589203.rc4593754303@nixpkgs.nixlore.dev>
In-Reply-To: <589203.patch.1a1580dda67d@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev> <589203.patch.1a1580dda67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203#discussion_r4593754303
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/qemu.py b/pkgs/build-support/testers/image-test-driver/image_test_driver/machine/qemu.py
> @@ -0,0 +1,119 @@
> [...]
> +        if str(uploaded) != str(destination):
> +            # We avoid `mv x x` by comparing first.
> +            await self._vm.execute("mv", str(uploaded), str(destination))
> +
> +    async def copy_from_machine(self, source: str, target_dir: str = "") -> None:
> +        """Copy a guest file into the test output, under `target_dir`."""
> +        assert self._vm is not None, "machine is not running"
> +        # We do lexical checks here because `resolve()` would interact with the filesystem.

Check failure from ruff for this line:
```
## ty
All checks passed!
## ruff check
E501 Line too long (91 > 88)
   --> build/lib/image_test_driver/machine/qemu.py:102:89
    |
100 |         """Copy a guest file into the test output, under `target_dir`."""
101 |         assert self._vm is not None, "machine is not running"
102 |         # We do lexical checks here because `resolve()` would interact with the filesystem.
    |                                                                                         ^^^
103 |         # It's not meant to be a security check but a help for genuine mistakes.
104 |         if (
    |
```
