From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] agentaps: 0.5.0 -> 0.6.0
Date: Mon, 19 Oct 2026 09:37:45 +0000
Message-ID: <575919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575919
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Agentaps from 0.5.0 to [0.6.0](https://github.com/cachix/agentaps/releases/tag/v0.6.0), including the embedded Ghostty terminal and voice recording support.

Add Zig 0.16 and use its dependency fetcher to make the Ghostty build work offline in the Nix sandbox. Add libc++, libxml2, and ALSA, refresh the source and Cargo hashes, and follow the upstream move to `cachix/agentaps`.

Validation: `nix-build -A agentaps --no-out-link --option sandbox true` passed on x86_64-linux, including the upstream Rust tests and the installed `agentaps --version` check (0.6.0). The existing login-shell test skip is unchanged. Formatting and whitespace checks pass. An isolated sandboxed Ghostty build was also used during debugging. GUI smoke testing and nixpkgs-review were not performed.

Assistance disclosure: prepared with OpenAI Codex (GPT-6), including this description. Validation uses nix-build, nixfmt, and git diff --check. This PR remains a draft pending human review under the automation/AI policy.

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
  - [ ] [NixOS tests] in [nixos/tests].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575919
base-commit: 0024ef4097f8998868024d4da7ead5efbacfcc66
