From: "smalldave" <smalldave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/syncoid: catch up missed timer runs (Persistent=true)
Date: Mon, 31 Aug 2026 22:28:14 +0000
Message-ID: <558600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558600
X-GitHub-Login: smalldave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using startAt for the syncoid timer defaults Persistent=false, The PR explicitly sets it to true so that Syncoid runs on a machine that is off once the machine is back on.

If changing the default behavior is an issue (I can't come up with any concrete reason why) then we could at least allow a way to override it as part of the configuration.

## Things done

- Explicitly created timer with Persistent=true

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests) (`nixosTests.sanoid`).
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---

*Disclosure per the automation/AI policy: this change and PR description
were prepared with the assistance of Claude Code (claude-fable-5),
reviewed and submitted by a human.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558600
base-commit: ae82ee99a74498bf2481da2bc6df46e636f80957
