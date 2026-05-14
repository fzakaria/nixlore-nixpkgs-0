From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Thu, 14 May 2026 09:54:55 +0000
Message-ID: <520061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deprecation section currently says "There is currently no policy when to remove a package" and then jumps straight to the removal steps. Which demands for inserting a `throw`

Although I feel like we are actually already living a three stage lifecycle. As seen in: maintainers/scripts/remove-old-aliases.py
We usually insert warnings & aliases before removal (throw), but this guide does not mention any of that.

i noticed some issues when tracing commits how people apply this guide: (I will not include any references here, because i dont want to point fingers at anyone)

- Introducing a `throw`, will immediately brick evaluation of all downstream users. (We can do this better)
- The message often explains *why* it was removed, however does often not include a migration instruction, regardless if one exists.

I think this is a structural issue with this document and here is what i would like to add to improve this:

1. Ask for introducing evaluation `warning` via `warnAlias` before removal. This should by applied when it makes sense, based on blast-radius. Sometimes it is not worth doing and we should just add a `throw` directly. This is where the package maintainer needs to apply their own judgement.

2. Ask for actionable messages. The updated examples should foster actionable messages.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/520061
base-commit: d1ff9384edfee8c352429007d0efa2f03aaf1d8a
