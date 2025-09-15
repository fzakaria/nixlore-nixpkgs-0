From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/podman: `runc` container runtime is forced as a dependency
Date: Mon, 15 Sep 2025 21:56:04 +0000
Message-ID: <443274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443274
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The module forces the `podman` package to always pull in the (Docker-related) `runc` container runtime, while it also pulls in podman-related `crun` runtime (which podman will also prefer).

Source:  https://github.com/NixOS/nixpkgs/blob/9a094440e02a699be5c57453a092a8baf569bdad/nixos/modules/virtualisation/podman/default.nix#L164-L166

This was introduced with commit 2232311 without any comment or explanation (this commit itself has, of course, the greatest of all messages: "Update")

### Steps to reproduce

Setting 
```
virtualisation.podman.package = pkgs.podman.override {
        extraRuntimes = [];
};
```
expecting the [extraRuntimes default of the package](https://github.com/NixOS/nixpkgs/blob/9a094440e02a699be5c57453a092a8baf569bdad/pkgs/by-name/po/podman/package.nix#L27) to be disabled.

### Expected behaviour

runc should no longer be pulled in as an extra runtime

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

https://podman.io/docs/installation#crun--runc

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.05 (Warbler), 25.05.20250910.8cd5ce8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/mg5riyrz6hva7njw82gr5ghvajklkccq-source`

### Notify maintainers

@saschagrunert @vdemeester 

(And @SebTM for the commit in question)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443274
