From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: Replace "// optionalAttrs" with nullable attr name
Date: Mon, 04 Aug 2025 15:30:01 +0000
Message-ID: <430969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430969
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As in https://github.com/NixOS/nixpkgs/pull/430132, it saves a lot of set allocations and merge operations, but makes code harder to read.

I've tried introducing a function like this to make code cleaner, but it increases number of envs and space taken by them significantly:
```nix
  optionalAttr = cond: name: if cond then name else null;
```
I've also tried applying this logic to the section with `isDarwin`, but it makes things measurably worse for `x86_64-linux` eval.

Here are significant metrics gathered for `x86_64-linux` eval on my machines:

| metric | mean_before | mean_after | mean_diff | mean_%_change | p_value | t_stat |
| - | - | - | - | - | - | - |
| cpuTime | 38.1802 | 37.8518 | -0.3284 | -1.2641 | 0.5332 | -0.6454 |
| envs.bytes | 893432387.6364 | 866216152.7273 | -27216234.9091 | -3.2010 | 0.0001 | -6.4520 |
| envs.elements | 65051632.1818 | 63350762.0909 | -1700870.0909 | -2.7357 | 0.0001 | -6.4520 |
| envs.number | 46627416.2727 | 44926257.0000 | -1701159.2727 | -3.8583 | 0.0001 | -6.4519 |
| gc.cycles | 10.9091 | 10.7273 | -0.1818 | -1.2554 | 0.1669 | -1.4907 |
| gc.heapSize | 3793414330.1818 | 3808570647.2727 | 15156317.0909 | 0.3018 | 0.7473 | 0.3313 |
| gc.totalBytes | 6934161339.6364 | 6792827748.3636 | -141333591.2727 | -2.1639 | 0.0001 | -6.5707 |
| nrFunctionCalls | 42352816.8182 | 40651657.5455 | -1701159.2727 | -4.2193 | 0.0001 | -6.4519 |
| nrOpUpdateValuesCopied | 112653866.8182 | 108331752.7273 | -4322114.0909 | -4.0958 | 0.0001 | -6.5699 |
| nrOpUpdates | 5010432.6364 | 4033244.9091 | -977187.7273 | -19.3867 | 0.0001 | -6.4689 |
| nrThunks | 56828714.1818 | 55127844.0909 | -1700870.0909 | -3.1665 | 0.0001 | -6.4520 |
| sets.bytes | 2586801697.4545 | 2535201988.3636 | -51599709.0909 | -2.1743 | 0.0001 | -6.5502 |
| sets.elements | 151548136.5455 | 148559516.3636 | -2988620.1818 | -2.1445 | 0.0001 | -6.5267 |
| sets.number | 10126969.5455 | 9890607.9091 | -236361.6364 | -2.6579 | 0.0000 | -6.8169 |
| time.cpu | 38.1802 | 37.8518 | -0.3284 | -1.2641 | 0.5332 | -0.6454 |
| time.gc | 8.1961 | 7.7776 | -0.4185 | -2.8841 | 0.4146 | -0.8511 |
| time.gcFraction | 0.2630 | 0.2505 | -0.0125 | -2.2664 | 0.2787 | -1.1456 |
| values.bytes | 1919952840.0000 | 1879131957.8182 | -40820882.1818 | -2.3468 | 0.0001 | -6.4520 |
| values.number | 79998035.0000 | 78297164.9091 | -1700870.0909 | -2.3468 | 0.0001 | -6.4520 |

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/430969
base-commit: c02976ad5fbd7c2ba6ddb251fcb45543247bb90c
