From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nextflow: 24.04.2 -> 25.04.8, fix bash path in shellPath() for trace wrapper
Date: Tue, 14 Oct 2025 14:56:58 +0000
Message-ID: <451971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451971
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

This PR updates **Nextflow** to version **25.04.8** and fixes an issue specific to NixOS where `/bin/bash` is not available.

### Problem

Nextflow hardcodes `/bin/bash` in several places.
While the `BASH` constant was patched in Nixpkgs to use the Nix store path, the `shellPath()` method was missed.
This method is used when:

* `statsEnabled = true` (trace or report enabled)
* `fixOwnership()` returns true (for Docker ownership fix)

This caused errors on NixOS:

```
.command.run: line 289: /bin/bash: No such file or directory
```

### Solution

Added a missing substitution for the `shellPath()` return value to use the Nix store bash.
Containerized executions are unaffected, as the existing revert logic restores `/bin/bash` inside FHS environments.

### Related upstream issue

* [nextflow-io/nextflow#1598 — Use "/usr/bin/env bash" instead of "/bin/bash"](https://github.com/nextflow-io/nextflow/issues/1598)

---

## Things done

* Built on platform:

  * [x] x86_64-linux
  * [x] aarch64-darwin
* Tested, as applicable:

  * [ ] [NixOS tests] in [nixos/tests].
  * [ ] [Package tests] at `passthru.tests`.
  * [ ] Ran `nixpkgs-review` on this PR.
  * [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
* Nixpkgs Release Notes

  * [x] Package update: from 24.04.2 → 25.04.8
* NixOS Release Notes

  * [ ] Module addition.
  * [ ] Module update.
* [x] Fits [CONTRIBUTING.md], [pkgs/README.md], and [maintainers/README.md].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/451971
base-commit: 602bf24a14f76333e3a06b7eb9dded581d428a92
