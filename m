From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/phpfpm: more aggressive hardening
Date: Sun, 22 Nov 2026 21:18:08 +0000
Message-ID: <591856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP had two releases with a bunch of security vulns and that's also pretty exposed software.

For now it's still `root` that the service runs at[1], so this greatly reduces the surface already. I'm trying to get things done here that apply to 99% of all software and thus qualify as default without chasing regressions.

Two noteworthy things:

* MemoryDenyWriteExecute=no doesn't seem doable due to PCRE2 use (pcre.jit=on) and I could trivially trigger test failures in multiple applications because of this. Needs more work if feasible at all.

* SystemCallFilter=@system-service seems a sensible default. `~@privileged` broke at least the Nextcloud's mail test:

        nextcloud # [74375.719442] nextcloud phpfpm-nextcloud-pre-start[398]: chown: changing ownership of '/run/phpfpm-nextcloud/credentials/mail_smtppassword': Operation not permitted
        nextcloud # [74375.719686] nextcloud phpfpm-nextcloud-pre-start[398]: chown: changing ownership of '/run/phpfpm-nextcloud/credentials/': Operation not permitted
        nextcloud # [74378.658793] nextcloud systemd[1]: phpfpm-nextcloud.service: Control process exited, code=exited, status=1/FAILURE

[1] Follow-up would be to also look into changing this.

cc @mweinelt @nixos/php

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
GitHub: https://github.com/NixOS/nixpkgs/pull/591856
base-commit: c9fe170dd9c4838afd930162c88663e67616755e
