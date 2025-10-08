From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: remove usages of obsolete pie hardening flag
Date: Wed, 08 Oct 2025 04:50:20 +0000
Message-ID: <449771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449771
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #205031

In #439314 gcc was configured to enable PIE by default, matching our LLVM toolchains and how most distros have configured GCC for the last decade.
In #442510 the pie hardening flag was removed from wrappers.

This PR is the last remaining step which removes treewide usage of the nonoperational flag.

Testing that packages setting `hardeningDisable = pie` continue to build now that pie is on by default in gcc was performed earlier, see https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3246814721 and [this testing log](https://gist.github.com/LunNova/00645ba8a7890a5b59b7519611847adc).

## Things done

- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
     - This is a large rebuild, arbitrarily tested `nixosTests.boot.biosCdrom`
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - Ran with specific packages due to size
- Nixpkgs Release Notes
  - [x] Release note for PIE flag removal was added in #442510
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
GitHub: https://github.com/NixOS/nixpkgs/pull/449771
base-commit: 7c3bff4f9bd52bbb66e937886db4c554e8916fc4
