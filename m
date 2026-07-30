From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/ec2-metadata-fetcher: fail instead of fetch with invalid token
Date: Thu, 30 Jul 2026 09:37:48 +0000
Message-ID: <547362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547362
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetch-ec2-metadata` could report success having fetched nothing. If all 10 IMDSv2 token-validation attempts 401'd, the script fell out of the loop, fetched every metadata path anyway behind `get_imds`' `|| true`, wrote nothing and exited 0. `/etc/ec2-metadata/user-data` never appeared and `amazon-init` silently skipped the instance's user data on first boot, with every unit green.

- Re-acquire the token before each validation retry. The 401s follow a PUT that looked healthy, so the token we hold is itself suspect. Skipped when we never got one, so the token-less IMDSv1 path costs no extra requests.
- Exit non-zero if validation never succeeds, instead of issuing requests we know will be rejected. Behaviour change: machines on this profile without a reachable IMDS now show a failed unit rather than quietly doing nothing (release note included).
- Retry it: `Restart=on-failure`, `RestartSec=10`, `StartLimitIntervalSec=300`, `StartLimitBurst=5`. The failure is usually transient at first boot, and a run takes over ten seconds, so the default start-limit window would never trip and the unit would restart forever.
- `nixosTests.ec2-image`: subtest for an IMDS that rejects the token it just issued, via an optional `latest/api/token-issued` file in the shared mock. Fails on master.

The IMDSv2 success path and the token-less path are unchanged. Same class of failure as #447266, which was closed unreviewed in January.

Fixes #542874

Assisted-by: Claude Code (claude-opus-5)
Claude-Session: https://claude.ai/code/session_01PsqGhkpjsb4kKAdVz25xKN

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
  - [x] Module update: when the change is significant.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547362
base-commit: 4beca823f4f72ff32daf5d096530b6e86601ce13
