From: "bonsairobo" <bonsairobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex: crashes at `cuInit` when loading libcuda.so
Date: Fri, 02 Jan 2026 00:35:20 +0000
Message-ID: <476086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476086
X-GitHub-Login: bonsairobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

```
Process 1040290 (Plex Media Serv) of user 193 dumped core.

    Module libgcompat.so.0 without build-id.
    Module ld-musl-x86_64.so.1 without build-id.
    Module libc++.so.2 without build-id.
    Stack trace of thread 1040290:
    #0  0x00007f4c30cd196c n/a (libcuda.so.1 + 0x2d196c)
    #1  0x00007f4c30d31612 n/a (libcuda.so.1 + 0x331612)
    #2  0x00007f4c30d27390 cuInit (libcuda.so.1 + 0x327390)
    #3  0x00007f4c3b6d160f n/a (Plex Media Server + 0x10d160f)
    #4  0x00007f4c3b6d2312 n/a (Plex Media Server + 0x10d2312)
    #5  0x00007f4c3b7bc8af n/a (Plex Media Server + 0x11bc8af)
    #6  0x00007f4c3b7b94ac n/a (Plex Media Server + 0x11b94ac)
    #7  0x00007f4c3b7634ab n/a (Plex Media Server + 0x11634ab)
    #8  0x00007f4c3b763471 n/a (Plex Media Server + 0x1163471)
    #9  0x00007f4c3b8236a5 n/a (Plex Media Server + 0x12236a5)
    #10 0x00007f4c3b7631bd n/a (Plex Media Server + 0x11631bd)
    #11 0x00007f4c3b6fac24 n/a (Plex Media Server + 0x10fac24)
    #12 0x00007f4c3b832195 n/a (Plex Media Server + 0x1232195)
    #13 0x00007f4c3bc01a62 n/a (ld-musl-x86_64.so.1 + 0x52a62)
    ELF object binary architecture: AMD x86-64

plex.service: Main process exited, code=exited, status=139/n/a
```

### Steps to reproduce

Just add this config:

```nix
  services.plex = {
    enable = true;
    openFirewall = true;
  };
```

### Expected behaviour

Don't crash

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 26.05 (Yarara), 26.05.20251225.3e2499d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/0lc6kbmhkqk8vmgflpn2n1d1qb3vl2f5-source`

### Notify maintainers

@badmutex @Forkk @LnL7 @pjones @thoughtpolice @MayNiklas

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476086
