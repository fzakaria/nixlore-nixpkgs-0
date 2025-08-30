From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: holos: build failure in restricted environment (Darwin)
Date: Sat, 30 Aug 2025 01:14:18 +0000
Message-ID: <438457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438457
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

```
$ uname -a
Darwin darwin01 24.6.0 Darwin Kernel Version 24.6.0: Mon Jul 14 11:30:40 PDT 2025; root:xnu-11417.140.69~1/RELEASE_ARM64_T8132 arm64

$ nix build --file . holos --rebuild
error: builder for '/nix/store/2lzaj0kw43d1scz2f9z150mvkpi27wi4-holos-0.104.1.drv' failed with exit code 1;
       last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/1lcvfxvyfjq8pz3a9z131h0a3cm4nhhl-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd/holos
       > buildPhase completed in 32 seconds
       > Running phase: checkPhase
       > panic: open /etc/protocols: operation not permitted
       >
       > goroutine 1 [running]:
       > modernc.org/libc/honnef.co/go/netdb.init.0()
       >    /private/tmp/nix-build-holos-0.104.1.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x648
       > FAIL   github.com/holos-run/holos/cmd/holos    0.648s
       > FAIL
       For full logs, run:
         nix log /nix/store/2lzaj0kw43d1scz2f9z150mvkpi27wi4-holos-0.104.1.drv
```

I can reproduce it when running on community builder; but not locally on my laptop.

### Steps to reproduce

.

### Expected behaviour

Build succeeds?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/i24rwcbpcdvxczgg4xng77ari3cc7smg-source`
```

### Notify maintainers

@cameronraysmith 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438457
