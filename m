From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 24 Aug 2025 04:29:19 +0000
Message-ID: <436358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we now have a more strict nixpkgs-vet, deal with all the Gradle callPackage (including for unwrapped versions) in the package set, instead of continuing to fight against CI. See #421047 for context.

Should retain complete compatibility with previous nixpkgs versions, particularly check that there were no messups in the review.

(Related note: did gradleGen and wrapGradle need to be exposed? I've moved them to a let block, that is the only possible incompatibility but nothing was referencing them.)

Testing:
```
nom-build -A gradle_7 -A gradle_7-unwrapped -A gradle_8 -A gradle_8-unwrapped -A gradle_9 -A gradle_9-unwrapped \
    -A gradle -A gradle-unwrapped \
    -A gradle-packages
/nix/store/pfgchfmna0cfrqlxhxb3bmi4k01q6vxb-gradle-7.6.6
/nix/store/7ypr35w5g1c4bp55gn8r1dc5dpyr6x4s-gradle-7.6.6
/nix/store/klws7nsbs5bvxxi79j0m2xbiiw4fxdai-gradle-8.14.3
/nix/store/wzwhbsz5f98pychmffzpflkqp33qls9z-gradle-8.14.3
/nix/store/dj9pn0gxk5wpkcvwslrlxihmq9qz5sxx-gradle-9.0.0
/nix/store/vhjrb76n297mfv4an92yihl4g9kf24dz-gradle-9.0.0
/nix/store/klws7nsbs5bvxxi79j0m2xbiiw4fxdai-gradle-8.14.3
/nix/store/wzwhbsz5f98pychmffzpflkqp33qls9z-gradle-8.14.3
```
Rebuild count should be 0.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/436358
base-commit: e0403b680c98b6d2009304c690df364ba484c179
