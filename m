From: "preArcMed821" <preArcMed821@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluetui: Missing dbus runtime dependency
Date: Tue, 31 Mar 2026 19:41:06 +0000
Message-ID: <505434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505434
X-GitHub-Login: preArcMed821
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When installing and running bluetui, you are presented with the following error:

Could not start dynamically linked executable: bluetui
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld

I have been able to work around the issue by adding, the following but I think this should not be necessary, looking at other configs on github, I can't see any requirement for nix-ld:

```
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    dbus  # provides libdbus-1.so.3
  ];
```

When running `ldd $(which bluetui)`:

linux-vdso.so.1 (0x00007fe53bca3000)
libdbus-1.so.3 => not found
libgcc_s.so.1 => /nix/store/vpxblivamvic1p5r5zny934jvg33m50r-xgcc-15.2.0-libgcc/lib/libgcc_s.so.1 (0x00007fe53bc6e000)
libm.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libm.so.6 (0x00007fe53bb76000)
libc.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 (0x00007fe53b400000)
/lib64/ld-linux-x86-64.so.2 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007fe53bca5000)

All libraries link to the store ok with the exception of libdbus.

AI suggests changing this section, I have no idea if it's correct:

```
 buildInputs = [
    dbus
  ];
```

to:

```
 buildInputs = [
    dbus.lib
  ];
```

Apologies if I'm missing something simple.



### Steps to reproduce

Add to config:

```
  environment.systemPackages = with pkgs; [
    bluetui
  ];
```

and run with `bluetui`

### Expected behaviour

The app launches without error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10, NixOS, 26.05 (Yarara), 26.05.20260328.8110df5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source`

### Notify maintainers

@donovanglover and @matthiasbeyer 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505434
