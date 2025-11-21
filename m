From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcc: Exception: Failed to compile BPF module <text>
Date: Fri, 21 Nov 2025 10:49:40 +0000
Message-ID: <463712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463712
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Running `tcplife` binary fails with an error.

### Steps to reproduce

1. Run `nix-shell -p bcc`
2. Run `tcplife` (or `sudo tcplife`)

### Expected behaviour

Simply running `tcplife` binary should probably not fail like this.

### Screenshots

_No response_

### Relevant log output
```console
[nix-shell:~]$ tcplife 
modprobe: ERROR: could not insert 'kheaders': Operation not permitted
Unable to find kernel headers. Try rebuilding kernel with CONFIG_IKHEADERS=m (module) or installing the kernel development package for your running kernel version.
chdir(/run/booted-system/kernel-modules/lib/modules/6.17.7/build): No such file or directory
Traceback (most recent call last):
  File "/nix/store/023526yqz5kskn34ykrmj6vfkn8cwfgv-bcc-0.34.0/share/bcc/tools/.tcplife-wrapped", line 475, in <module>
    b = BPF(text=bpf_text)
        ^^^^^^^^^^^^^^^^^^
  File "/nix/store/023526yqz5kskn34ykrmj6vfkn8cwfgv-bcc-0.34.0/lib/python3.12/site-packages/bcc-0.34.0-py3.12.egg/bcc/__init__.py", line 505, in __init__
Exception: Failed to compile BPF module <text>
[nix-shell:~]$ sudo tcplife 
In file included from /virtual/main.c:3:
In file included from include/linux/tcp.h:9:
In file included from include/net/sock.h:14:
In file included from include/linux/netdevice.h:26:
In file included from include/uapi/linux/neighbour.h:6:
In file included from include/linux/netlink.h:9:
In file included from include/net/scm.h:9:
In file included from include/linux/security.h:15:
include/linux/bpf.h:905:7: error: use of undeclared identifier 'BPF_LOAD_ACQ'
  905 |         case BPF_LOAD_ACQ:
      |              ^
include/linux/bpf.h:906:7: error: use of undeclared identifier 'BPF_STORE_REL'; did you mean 'BPF_KPTR_REF'?
  906 |         case BPF_STORE_REL:
      |              ^~~~~~~~~~~~~
      |              BPF_KPTR_REF
include/linux/bpf.h:184:2: note: 'BPF_KPTR_REF' declared here
  184 |         BPF_KPTR_REF   = (1 << 3),
      |         ^
2 errors generated.
Traceback (most recent call last):
  File "/nix/store/023526yqz5kskn34ykrmj6vfkn8cwfgv-bcc-0.34.0/share/bcc/tools/.tcplife-wrapped", line 475, in <module>
    b = BPF(text=bpf_text)
        ^^^^^^^^^^^^^^^^^^
  File "/nix/store/023526yqz5kskn34ykrmj6vfkn8cwfgv-bcc-0.34.0/lib/python3.12/site-packages/bcc-0.34.0-py3.12.egg/bcc/__init__.py", line 505, in __init__
Exception: Failed to compile BPF module <text>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.812778.3acb677ea67d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/7gqdrfgabgxvibhdc0lrznlxqcpsb1yx-nixos-25.05/nixos`

### Notify maintainers

@ragnard @Mic92 @thoughtpolice @martinetd @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463712
