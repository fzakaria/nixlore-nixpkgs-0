From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nordvpn: check built-in kernel modules
Date: Wed, 18 Nov 2026 15:11:52 +0000
Message-ID: <586090.c6982622255@nixpkgs.nixlore.dev>
In-Reply-To: <586090@nixpkgs.nixlore.dev>
References: <586090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586090#issuecomment-6982622255
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [ofborg logs](https://logs.ofborg.org/?attempt_id=6a6c1c31-3fdd-41cd-ada1-d0e9fa6e63fb&key=nixos%2Fnixpkgs.586090) show the aarch64-linux run failing with `Shell did not start in time`. The ofborg aarch64 test falls back to slow aarch software emulation:
```
qemu-system-aarch64: Could not access KVM kernel module: No such file or directory
qemu-system-aarch64: failed to initialize kvm: No such file or directory
qemu-system-aarch64: falling back to tcg
```
Log excerpt
```
       >   File "/nix/store/r903a0w523yq6sxlwynl0k2dzc6fa44q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 1444, in connect
       >     raise RuntimeError("Shell did not start in time")
       > RuntimeError: Shell did not start in time
```
Do you have an aarch64 machine with kvm support lying around (e.g. Raspberry Pi 5)?
