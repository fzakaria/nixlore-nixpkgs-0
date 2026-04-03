From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] felix86: init at 26.04
Date: Fri, 03 Apr 2026 10:56:45 +0000
Message-ID: <499514.c4182998237@nixpkgs.nixlore.dev>
In-Reply-To: <499514@nixpkgs.nixlore.dev>
References: <499514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499514#issuecomment-4182998237
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've split the module into a [separate PR](https://github.com/NixOS/nixpkgs/pull/506264) since that may need more work, whereas the package itself is good to be merged in my opinion. I even ran [binary tests](https://github.com/felix86-emu/binary_tests) in hopes of verifying this:
```shellSession
$ git clone https://github.com/felix86-emu/binary_tests && cd binary_tests
$ ./install-tests.sh /tmp/felix86-rootfs/opt/tests
$ ./run-tests.sh ./felix86 /tmp/felix86-rootfs/opt/tests
```
./felix86
```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -I nixpkgs=/path/to/nixpkgs -p qemu pkgsCross.riscv64.felix86

FELIX86_PATH=$(type -p felix86)
qemu-riscv64 -cpu max,vlen=256 "$FELIX86_PATH" "$@"
```
Test results

[felix86-binary-tests-result.txt](https://github.com/user-attachments/files/26458587/felix86-binary-tests-result.txt)

Not all tests are succeeding, but this may be due to using QEMU.
