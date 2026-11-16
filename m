From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 16:04:38 +0000
Message-ID: <589077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We come back to the same question after each argument: how could we have handled this better? Senior Nixpkgs contributors studied this problem. Alas, the process lives in folklore.

The history of the repository shows that mechanical reverts are mostly understood. Social reverts are not.

Statistics around reverts in nixpkgs
Method: find each commit whose first line starts with `Revert` in all refs (5 711 commits). Read the `This reverts commit <sha>` trailer to find the commit that each revert undoes.
```
  Reverts in the tree
    Commits whose first line starts with `Revert`  5 711
      written as `Revert "…"`                      5 551
      written in another form                        160
      with the commit that they undo               4 356

  Time between the reverted commit and the revert
    less than a minute                              29
    less than an hour                              423
    less than a day                              1 273
    less than a week                             2 267
    less than a month                            3 218
    less than a year                             4 007
    more than a year                               104

  Chains: a revert whose target is also a revert
    Depth 2                                        222
    Depth 3                                         12
    Depth 4                                          3
    Last depth 3                            2022-02-08
    Last depth 4                            2020-12-28

The same two trends for each year:

  Year   Reverts   Chains   Share   With reason
  2018       460       26    5.7%         60.7%
  2019       364       27    7.4%         61.0%
  2020       504       40    7.9%         63.1%
  2021       398       18    4.5%         51.5%
  2022       396       21    5.3%         47.0%
  2023       582       23    4.0%         43.0%
  2024       632        0    0.0%         42.6%
  2025       523        1    0.2%         30.8%
  2026       417        2    0.5%         28.1%
```
Counting methodology:

- the commit date is the time basis
- `git log --grep='^Revert'`

Expectations around merge: I will leave this open for a week.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589077
base-commit: 1243de60c8c2ddccdf6c7b9ec21af994d996465c
