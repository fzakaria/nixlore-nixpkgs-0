From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nrfutil: binary not patched to run
Date: Thu, 28 Aug 2025 08:26:27 +0000
Message-ID: <437836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437836
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

So the `nrfutil` tool itself is patched correctly to execute on Nixos.

However, the binary itself doesn't do much and additional binaries must be downloaded.

However, as they are downloaded they are not patched. Also they are downloaded to user home dir instead to the store.

```
[nix-shell:/etc/nixos]$ ldd /home/pethod/.nrfutil/bin/nrfutil-device
	linux-vdso.so.1 (0x00007fb775227000)
	libudev.so.1 => not found
	libgcc_s.so.1 => /nix/store/f6famnry0piih1d3hh6y73fxx05jxsa8-xgcc-14.3.0-libgcc/lib/libgcc_s.so.1 (0x00007fb7751f1000)
	libm.so.6 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libm.so.6 (0x00007fb774518000)
	libc.so.6 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6 (0x00007fb774200000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fb775229000)

[nix-shell:/etc/nixos]$ ldd /home/pethod/.nrfutil/bin/nrfutil-
nrfutil-ble-sniffer  nrfutil-device       nrfutil-trace        

[nix-shell:/etc/nixos]$ ldd /home/pethod/.nrfutil/bin/nrfutil-ble-sniffer 
	linux-vdso.so.1 (0x00007f3b222b9000)
	libudev.so.1 => not found
	libgcc_s.so.1 => /nix/store/f6famnry0piih1d3hh6y73fxx05jxsa8-xgcc-14.3.0-libgcc/lib/libgcc_s.so.1 (0x00007f3b22283000)
	libm.so.6 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libm.so.6 (0x00007f3b2219b000)
	libc.so.6 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6 (0x00007f3b21800000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f3b222bb000)

[nix-shell:/etc/nixos]$ ldd /home/pethod/.nrfutil/bin/nrfutil-trace 
	linux-vdso.so.1 (0x00007f06d8add000)
	liblzma.so.5 => not found
	libgcc_s.so.1 => /nix/store/f6famnry0piih1d3hh6y73fxx05jxsa8-xgcc-14.3.0-libgcc/lib/libgcc_s.so.1 (0x00007f06d8aa7000)
	libm.so.6 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libm.so.6 (0x00007f06d89bf000)
	libc.so.6 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6 (0x00007f06d8000000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f06d8adf000)
```

### Steps to reproduce

```
nix-shell -p nrfutils
nrfutil install device trace ble-sniffer
nrfutil device
nrfutil trace
nrfutil ble-sniffer
```

### Expected behaviour

The executable is loaded and launched 

### Screenshots

_No response_

### Relevant log output

```console
The relevant step is:

[nix-shell:/etc/nixos]$ nrfutil install device trace ble-sniffer
[00:00:09] ###### 100% [Install packages] Install packages

Where it downloads the binaries from remote. So guess they should be also included in the package itself so they are placed in the store.
```

### Additional context

Well this tool is needed to interface with external HW Nordic MCUs. At the current state it's not usable without manual steps.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`

### Notify maintainers

@ezrizhu @isabelroses 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437836
