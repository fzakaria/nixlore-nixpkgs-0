From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: airshipper: fails to run on wayland with `NoWaylandLib`
Date: Tue, 04 Nov 2025 22:49:28 +0000
Message-ID: <458636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458636
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug


Trying to run Veloren with `airshipper run` fails on wayland with panic mentioning `NoWaylandLib` error.

### Steps to reproduce

1. `nix run nixpkgs#airshipper run`
2. press "y" when prompted to download latest verion
3. observe the panic


### Expected behaviour

It runs Veloren

### Screenshots

_No response_

### Relevant log output

```console
2025-11-04T22:30:33.739309Z  INFO airshipper::cli: [Veloren] 2025-11-04T22:30:33.739273Z ERROR veloren_voxygen::panic_handler: VOXYGEN HAS PANICKED
2025-11-04T22:30:33.739319Z  INFO airshipper::cli: [Veloren]
2025-11-04T22:30:33.739320Z  INFO airshipper::cli: [Veloren] A critical error has occurred and Voxygen has been forced to terminate in an unusual manner. Details about the error can be found below.
2025-11-04T22:30:33.739321Z  INFO airshipper::cli: [Veloren]
2025-11-04T22:30:33.739322Z  INFO airshipper::cli: [Veloren] Panic reason: called `Result::unwrap()` on an `Err` value: Os(OsError { line: 89, file: "/root/.cargo/registry/src/index.crates.io-1949cf8c6b5b557f/winit-0.30.12/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib)) })
```

### Additional context

Similar to https://github.com/NixOS/nixpkgs/issues/446238

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251020.5e2a59a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/c17048aac33rid8xsgablc41hqj2v1dv-source`

### Notify maintainers

@90-008 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458636
