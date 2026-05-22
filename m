From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add simple-container, nixos/release{,-small}: add nixosTests.simple-container
Date: Fri, 22 May 2026 08:40:06 +0000
Message-ID: <522886.rc3287083708@nixpkgs.nixlore.dev>
In-Reply-To: <522886.rc3285395646@nixpkgs.nixlore.dev>
References: <522886@nixpkgs.nixlore.dev> <522886.rc3285395646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522886#discussion_r3287083708
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/simple-container.nix b/nixos/tests/simple-container.nix
> @@ -0,0 +1,11 @@
> [...]
> +  name = "simple-container";
> +
> +  containers.machine = { };
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("multi-user.target")
> +    machine.shutdown()

```
$ nix-build -A nixosTests.simple-container
...
kill NspawnMachine (pid 18)
Error during cleanup of machine:
error: Cannot build '/nix/store/pz9fr7h9r31lccih23rynrzvw62rmn3p-vm-test-run-simple-container.drv'.
```

Lol, that error message is not very helpful: https://github.com/NixOS/nixpkgs/pull/509687#issuecomment-4516939435.

Here's the actual exception backtrace:

```
kill NspawnMachine (pid 18)
Traceback (most recent call last):
  File "/nix/store/vmpkqdbjfr6pzx6cic7vfrwjcrgnfj1p-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py", line 285, in __exit__
    machine.release()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/vmpkqdbjfr6pzx6cic7vfrwjcrgnfj1p-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 1496, in release
    assert self.process is not None
           ^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError
```

Fixed in https://github.com/NixOS/nixpkgs/pull/522954
