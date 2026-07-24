From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] devmem2: drop
Date: Fri, 24 Jul 2026 11:04:27 +0000
Message-ID: <545198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545198
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is just broken on 64-bit platforms. The devmem implementation from toybox and busybox are better maintained anyway.

---

Longer blurb on why I think this should go.

<http://lartmaker.nl/lartware/port/devmem2.c>

What is a "word"? I don't know what you think, but I think you can probably agree that it's two halfwords.
```c
fprintf(stderr, "\nUsage:\t%s { address } [ type [ data ] ]\n"
	"\taddress : memory address to act upon\n"
	"\ttype    : access operation type : [b]yte, [h]alfword, [w]ord\n"
	"\tdata    : data to be written\n\n",
	argv[0]);
```
So this code just does the wrong thing on 64-bit Linux, where `short` is 16-bit and `long` is 64-bit:
```
case 'h':
	read_result = *((unsigned short *) virt_addr);
	break;
case 'w':
	read_result = *((unsigned long *) virt_addr);
	break;
```
As such, you literally cannot access 32-bit MMIO (which is rather common) with devmem2 on 64-bit Linux. By the way, the code also prints `unsigned long` with `%X` which is wrong (there's a `hardeningDisable = [ "format" ]; # fix compile error` to silence this error), so I think this was just some software stuck in 32-bit land.

Meanwhile both `toybox` and `busybox` are better maintained and provide a `devmem` command that actually does both 32-bit and 64-bit accesses (and hence, indeed, *works*).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545198
base-commit: fd10d5017a1be6f8efbd383250d4704d4bcd2295
