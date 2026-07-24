From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci: label pull requests by size
Date: Fri, 24 Jul 2026 01:20:43 +0000
Message-ID: <545087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545087
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pull request size does not _always_ determine review effort, but it
often does. Add labels to help reviewers estimate time and effort
required to assess a contribution.

Labels are: `7.size: {XS,S,M,L,XL}`. Classifier considers both lines
changed (deleted + added) and the number of files touched.

---

Example run:
```
$ gh pr view https://github.com/NixOS/nixpkgs/pull/544749 --json additions,deletions,changedFiles |\
node -e '
  const fs = require("node:fs")
  const pr = JSON.parse(fs.readFileSync(0, "utf8"))
  const { classifyPullRequestSize } = require("./pr-size.js")
  console.log({ ...pr, label: classifyPullRequestSize(pr) })
'
{ additions: 7, changedFiles: 1, deletions: 2, label: '7.size: XS' }
```
```
$ gh pr view https://github.com/NixOS/nixpkgs/pull/545064 --json additions,deletions,changedFiles |\
node -e '
  const fs = require("node:fs")
  const pr = JSON.parse(fs.readFileSync(0, "utf8"))
  const { classifyPullRequestSize } = require("./pr-size.js")
  console.log({ ...pr, label: classifyPullRequestSize(pr) })
'
{ additions: 18, changedFiles: 2, deletions: 2, label: '7.size: S' }
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545087
base-commit: 11666f06dcdee8b576a3e171f8b05ef20457f86a
