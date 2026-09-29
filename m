From: "silentpager-rocks" <silentpager-rocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] autobrr: 1.84.0 -> 1.87.0; nixos/autobrr: remove secretFile
Date: Tue, 29 Sep 2026 13:44:25 +0000
Message-ID: <568265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568265
X-GitHub-Login: silentpager-rocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update autobrr to 1.87.0 and remove the no-op `services.autobrr.secretFile` option.

- autobrr: 1.84.0 -> 1.87.0 ([changelog](https://github.com/autobrr/autobrr/releases)). Since 1.85.0 upstream requires Go 1.27, so the package now uses `buildGo127Module`. This is why the automatic CI bump has been failing for past few days.
- nixos/autobrr: remove `secretFile`. Upstream dropped the session secret in 1.82.0, so the option, `LoadCredential` and `AUTOBRR__SESSION_SECRET_FILE` have had no effect since then.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test


If you would rather have me remove the `services.autobrr.secretFile` config adjustment from this PR or make it surface as warning rather than a hard fail, please let me know. The freeform settings could include secrets such as databaseDSN or postgresPass but this was already preexisting and I did not want to add too many changes. If that should be adjusted in this PR too, please let me know. I can also revert those changes fully and only keep the 1.84.0 -> 1.87.0 bump.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568265
base-commit: 0f3e3d903ea6cb54f137532e3be39111bc8dfcc5
