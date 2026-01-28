From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDunePackage: the OCaml compiler is being detected as a runtime dependency for some packages
Date: Wed, 28 Jan 2026 07:58:58 +0000
Message-ID: <484653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484653
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

There is a problem with some OCaml packages that for some reason depend on the OCaml compiler at runtime, bloating the runtime closure (see screenshot running `nix-tree`). We probably need to address this in `buildDunePackage` and call `removeReferencesTo` by default.

### Steps to reproduce
```
nix run nixpkgs#nix-tree -- nixpkgs#ocamlPackages.eio
```
### Expected behaviour

No OCaml compiler in the runtime closure.

### Screenshots

https://github.com/user-attachments/assets/7de7f873-8d0c-427b-adc2-f61042e8408b

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

irrelevant

### Notify maintainers

@vbgl @ulrikstrid @stepbrobd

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484653
