From: "Axerox" <Axerox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pihole-ftl: fix log deleter quoting and condition, add test
Date: Mon, 09 Nov 2026 20:49:55 +0000
Message-ID: <585685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585685
X-GitHub-Login: Axerox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The query log deleter (`services.pihole-ftl.queryLogDeleter.enable`) fails with:
```
Nov 09 00:00:18 nixos systemd[1]: Starting Pi-hole FTL DNS query log deleter...
Nov 09 00:00:18 nixos echo[477942]: Deleting query logs older than 90 days
Nov 09 00:00:18 nixos pihole-FTL[477949]: Parse error in 2nd command line argument: near "/": syntax error
Nov 09 00:00:18 nixos pihole-FTL[477949]:   OM query_storage WHERE timestamp <= CAST(strftime(/run/current-system/sw/bin/b
Nov 09 00:00:18 nixos pihole-FTL[477949]:                                       error here ---^
Nov 09 00:00:18 nixos systemd[1]: pihole-ftl-log-deleter.service: Main process exited, code=exited, status=1/FAILURE
Nov 09 00:00:18 nixos systemd[1]: pihole-ftl-log-deleter.service: Failed with result 'exit-code'.
Nov 09 00:00:18 nixos systemd[1]: Failed to start Pi-hole FTL DNS query log deleter.
```
**Quoting.** The SQL argument was wrapped in single quotes but contains single quotes itself, so systemd ended the argument early. The `%s` in `strftime('%s', …)` was then expanded as the user shell specifier. Minimal repro in a unit file:
```ini
ExecStart=/run/current-system/sw/bin/printf '[%%s]\n' 'CAST(strftime('%s', date('now', '-90 day')) AS INT)'
```
prints
```
[CAST(strftime(/run/current-system/sw/bin/bash, date(now, -90]
[day)) AS INT)]
```
The command lines are now built with `utils.escapeSystemdExecArgs`.

**Condition.** `ConditionFileNotEmpty` was set in `serviceConfig`, where systemd ignores it. Moved to `unitConfig`.

**Test.** The new `nixosTests.pihole-ftl.log-deleter` inserts a 100-day-old entry and a 1-day-old entry, runs the deleter, and checks that only the old one is removed. It also checks that the deleter does not create a missing database. Verified:

- on master, the deletion check fails with the parse error above
- with only the quoting fix, the missing-database check fails (an empty DB gets created)
- with both fixes, the test passes

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

## Automation/AI

AI disclosure: Claude Code (claude-opus-5-5) helped write the fix, the test, the commit messages and this description, following the Automation/AI policy. Each commit carries an `Assisted-by:` trailer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585685
base-commit: 2e89d285aa70c9ae559e5cba3b5ceb964c54dcae
