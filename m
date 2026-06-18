From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pfixtools: pcre -> pcre2
Date: Thu, 18 Jun 2026 00:16:23 +0000
Message-ID: <532824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532824
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#356387

these patches were constructed by Claude from the following prompts:

> Can you scope out what would be involved in migrating
  https://github.com/Fruneau/pfixtools and
  https://github.com/Fruneau/libcommon to use pcre2?

> tell me more about the code unit width definition.

> okay, that makes sense.  please prepare a patch against libcommon
  that carries out this migration.

> please prepare a patch for the pfixtools repo as well.

the key bit of explanation from the 2nd prompt was:

> For this codebase, 8 is the only sensible choice. The strings being
  matched are email addresses and SMTP protocol data — plain
  ASCII/UTF-8 byte strings, exactly what PCRE1 was already treating
  them as.

the changes look plausible to me, but I have not done any real C programming since college 25+ years ago.  link to full chat session: https://claude.ai/share/9ec35d1c-e9fe-442a-ab33-3ecf4468c015

no attempt is being made to upstream these changes, as neither repo has seen any activity in 10 years.

Assisted-by: Claude:claude-4.6-sonnet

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
GitHub: https://github.com/NixOS/nixpkgs/pull/532824
base-commit: 3f3e05db7c727a56b92c2f73495e3f13e5593637
