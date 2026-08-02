From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Sun, 02 Aug 2026 19:35:39 +0000
Message-ID: <548530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR packages Dispatcharr 0.28.2 in nixpkgs.
Superseeds https://github.com/NixOS/nixpkgs/pull/497011

Dispatcharr is an IPTV stream, M3U/EPG, and HDHomeRun management
companion (https://github.com/Dispatcharr/Dispatcharr).

Changes:
- python3Packages.django-db-geventpool: init at 4.0.8
  Required PostgreSQL connection-pool dependency for Dispatcharr.
- dispatcharr: init at 0.28.2
  - Builds the Vite/React frontend inside the derivation.
  - Patches the npm lockfile so the webworkify-webpack GitHub
    shorthand is resolved from the npm registry.
  - Uses Django 6 via python3Packages.django_6.
  - Provides a dispatcharr-manage wrapper that exposes the
    runtime tools (ffmpeg, streamlink, uwsgi, vlc) on PATH.
  - Installs repo-root manage.py and version.py next to the
    site-packages so Django can find them at runtime.
  - Exposes `passthru.python` and `passthru.pythonPath` so the
    NixOS module can reuse the same Python environment.
- nixos/dispatcharr: init module
  - Minimal NixOS module that provisions PostgreSQL and Redis.
  - Runs migrations and collectstatic automatically.
  - Starts Daphne (web UI) plus Celery worker and beat.
  - Redirects mutable paths (static, media, backups, plugins) to
    the configured state directory instead of the Nix store.
  - Includes a NixOS VM test.

Tested:
- nix-build -A dispatcharr
- ./result/bin/dispatcharr-manage --version
- ./result/bin/dispatcharr-manage check (with sqlite/Redis disabled)
- nix-build -A nixosTests.dispatcharr
- ./ci/nixpkgs-vet.sh master

This PR was prepared with assistance from an AI coding assistant. I reviewed and tested all changes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548530
base-commit: 451bf9f2c2400e8c7187b7c2c212d4a1d1598149
