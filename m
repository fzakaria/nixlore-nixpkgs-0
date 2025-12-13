From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evcxr: runtime failure with "mold: fatal: unknown command line option: -run"
Date: Sat, 13 Dec 2025 19:56:01 +0000
Message-ID: <470532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470532
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Trying to run simple code with evcxr fails with an error about `mold`.



### Steps to reproduce

```console
$ nix run -i github:nixos/nixpkgs/2e0977107afca75db2966c059105370da3c71da5#evcxr
Welcome to evcxr. For help, type :help
>> println!("{}", String::from("foo") + "bar");
Error: Compilation failed, but no parsable errors were found. STDERR:
mold: fatal: unknown command line option: -run

STDOUT:
```

### Expected behaviour

Should run without error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm [still](https://github.com/NixOS/nixpkgs/issues/407234) not sure why mold is being included; I realize that upstream supports mold, but it is **not** required for `evcxr` as far as I can tell, and in this case is responsible for breakage.

### System metadata

- system: "x86_64-linux"
- host os: Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251117.89c2b23
- multi-user?: yes
- sandbox: yes
- version: nix-env (Nix) 2.31.2
- channels(root): ""
- nixpkgs: /nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source

### Notify maintainers


@protoben
@Ma27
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
GitHub: https://github.com/NixOS/nixpkgs/issues/470532
