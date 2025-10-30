From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: go build with 1.25 no longer static
Date: Thu, 30 Oct 2025 09:48:25 +0000
Message-ID: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

compiling with env.CGO_ENABLED=0 on 25.05 produced a static go binary without dynamic linker dependency

### Steps to reproduce

checkout current 25.11 staging

```
nix-repl> legacyPackages.x86_64-linux.cloudfoundry-cli.overrideAttrs({env.CGO_ENABLED=0;})
«derivation /nix/store/1iq0dwlyjizkrkjfvdw0kpr2zipdgkr2-cloudfoundry-cli-8.16.0.drv»

root@289ba3323ea5 /product/nixpkgs (git)-[heads/staging] # nix build "/nix/store/1iq0dwlyjizkrkjfvdw0kpr2zipdgkr2-cloudfoundry-cli-8.16.0.drv^*" --print-out-paths
/nix/store/gc73ia5zy12c2riy5hj21cdyhdz5jpgz-cloudfoundry-cli-8.16.0
nix build  --print-out-paths  121.32s user 20.28s system 350% cpu 40.422 total
root@289ba3323ea5 /product/nixpkgs (git)-[heads/staging] # file /nix/store/gc73ia5zy12c2riy5hj21cdyhdz5jpgz-cloudfoundry-cli-8.16.0/bin/cf
/nix/store/gc73ia5zy12c2riy5hj21cdyhdz5jpgz-cloudfoundry-cli-8.16.0/bin/cf: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/ld-linux-x86-64.so.2, stripped
```

### Expected behaviour

```ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, not stripped```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

x86-64-linux

### Notify maintainers


@NixOS/golang 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456953
