From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs30-small: init at 30.2
Date: Wed, 12 Nov 2025 15:48:08 +0000
Message-ID: <460970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces a new variant of Emacs named "emacs-small" that is a build of emacs with the least amount of features compiled in. This is useful for users that only want to use/study Emacs' base feature set or have the smallest possible installation of Emacs.

Size comparison using `nix path-info -Sh .#emacs30-small/pgtk/nox` though this over-estimates the size so the number shouldn't be taken exactly as is in terms of closure size increase on typical systems, but it still illustrates this point.
``` shellsession
/nix/store/jbjh9bfd04sqz9a53cgl45m5bd6mrdcd-emacs-pgtk-30.2        1.2G
/nix/store/78gxm9pl5s7k2zplz3qzmbrskwjyr2jy-emacs-30.2     1.1G
/nix/store/8xnyrbhl7x0ma8las7zk9gzwaz88fldh-emacs-nox-30.2         1.0G
/nix/store/7rn7krfdgkrxispx5wjdjjw33c3dki8r-emacs-small-30.2     294.8M
```
This build could also be used to in emacs package generation since it greatly reduces the closure size and it shouldn't introduce any regressions in compilation. If this is accepted then I wish to replace the default emacs package compiler to `emacs-small` (this is also similar to how Guix handles emacs packages, not using the default pinned emacs but using a minimal build).

The approach uses `.overrideAttrs` since it's more concise than overriding every default package attribute and may be the rare instance of `.overrideAttrs` being prone to less breakage.

`system-configuration-features` variable contains: `"GMP GNUTLS MODULES NOTIFY INOTIFY PDUMPER SECCOMP SOUND THREADS"` if you know how to further remove any features besides gnutls (which is needed because the built-in tls package is deprecated) then it should be added.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/460970
base-commit: 1fbc383986a08cc723216dd6b0c9e2aab7751ff8
