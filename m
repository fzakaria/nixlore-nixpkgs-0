From: "herruzo99" <herruzo99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.litellm: 1.108.0 -> 1.113.0
Date: Thu, 10 Dec 2026 14:22:51 +0000
Message-ID: <600360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600360
X-GitHub-Login: herruzo99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210142251.I95UITl5ualIUZBhEjP0CSnEUYvin3IyNgaUBiVUCQw@z>

Diff: https://github.com/BerriAI/litellm/compare/v1.108.0...v1.113.0
Changelog: https://github.com/BerriAI/litellm/releases/tag/v1.113.0

The Nix Maturin hook did not move `litellm/cli` to `litellm_cli`, so Uvicorn could not find the worker entry point. We now run LiteLLM’s existing packaging script after the Maturin build. This lets Uvicorn import the worker entry point without loading the entire SDK first.

### Testing

- Ran `--help` on the packaged `litellm`, `lite`, and `litellm-proxy` executables.
- Started the service with two workers in a NixOS VM. Both started successfully, and `/health/liveliness` returned HTTP 200.
- Started a fresh PostgreSQL database and generated the Prisma client. LiteLLM applied 269 migrations, and `/ui/` returned HTTP 200.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files in the `litellm` application output.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [NixOS tests] in [nixos/tests].

### Automation disclosure

- Packaging, debugging, and private review: pi 1.7.0 (deepseek-v4.1-flash, gpt-6.2-sol); see the `Assisted-by:` trailers.
- PR description: English translation from the submitter’s Spanish using pi 1.7.0 (gpt-6.2-sol).

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600360
base-commit: afcc6a963697d1c6dfc34e40c3d1f63a76b23b39
