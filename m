From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ci/github-script: minor security fixes
Date: Mon, 07 Dec 2026 15:30:24 +0000
Message-ID: <598803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598803
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **ci/github-script/commits: prevent malicious PRs from dismissing cherry-pick reviews**
  Anthropic reported an issue in this code. (Report ANT-2026-CP0KXYN8)

  Strictly interpreting the first paragraph and the "reproduction" section of the
  report, it's based on a false premise: it says that "review keys incorporate
  attacker-controlled content such as commit message text", which is just false
  (it's hardcoded, basically the name of the github-script file that is calling
  the function).

  However, it does gesture in the direction of a real problem in the code:
  it is possible to craft a diff or Not-cherry-picked-because message to contain
  the special text ``,
  which, if included in a comment, would cause the review to be dismissed
  automatically in the future.

  Fix this by not rendering that text.

  P.S. the report contains the word "gate" not one, not two, not three,
  but four times! Oh, Claude...

- **ci/github-script/bot: prevent ReDOS via commit subjects**
  Anthropic reported an issue in this code. (Report ANT-2026-R9D95FGT).

  The report was actually correct (although it said it was medium-severity, which is delusional).
  Congrats to Claude, I guess.

- **ci/github-script/merge: prevent ReDOS via comments**
  Mentioned in Anthropic's report no. ANT-2026-R9D95FGT.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/598803
base-commit: ec17a7780675d2a6897c41d41b9913d8d6f1b621
