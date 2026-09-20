From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cosmic: system76-scheduler pulls Clang/LLVM into system closure
Date: Sun, 20 Sep 2026 20:32:04 +0000
Message-ID: <565333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565333
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When updating recently, I noticed that Clang/LLVM libraries were pulled into my system closure. Upon inspection, it turned out that COSMIC is the culprit here, more specifically `system76-scheduler`, which was recently enabled by default in #562003.

`system76-scheduler` unconditionally sets:

https://github.com/NixOS/nixpkgs/blob/9ff591e1b5b11c6ca940ab47cf822247bb4c1e75/pkgs/by-name/sy/system76-scheduler/package.nix#L35

This embeds a reference to `bcc` into the package, which in turn pulls the Clang/LLVM libraries into the runtime closure. On my system, this increased the system closure by more than 800 MB.

There is a setting to disable `execsnoop`:

```nix
services.system76-scheduler = {
  useStockConfig = false;
  settings.processScheduler.useExecsnoop = false;
};
```

However, this only changes the scheduler configuration and does not remove `bcc` from the package closure.

### Steps to reproduce

1. Enable the COSMIC desktop with `services.desktopManager.cosmic.enable = true`
2. Disable `execsnoop` using `services.system76-scheduler.settings.processScheduler.useExecsnoop = false` and `useStockConfig = false`
3. Observe that `system76-scheduler` still pulls `bcc`, and consequently the Clang/LLVM libraries, into the system closure

### Expected behaviour

It would be nice if the `bcc` dependency could be made optional, so that disabling `useExecsnoop` also removes BCC and the resulting Clang/LLVM libraries from the system closure.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.45, NixOS, 26.11 (Zokor), 26.11.20260919.20b1ddd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/hqplg5bh73ijq5g6xpwsxsgvz4fj6v2r-source`

### Notify maintainers

@NixOS/cosmic

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565333
