From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wgnord: 0.2.1 -> 0.2.2
Date: Sun, 13 Sep 2026 03:58:39 +0000
Message-ID: <562767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562767
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/phirecc/wgnord/releases/tag/0.2.2

Supersedes #453208: that PR bumped `version` but left the 0.2.1 `src.hash`, and 0.2.2 does not build with the old resholve setup.

- 0.2.1 -> 0.2.2 with the hash Nix actually got from `fetchFromGitHub`
- install `template.conf` (referenced by the 0.2.2 script)
- rewrite the new `query` curl alias into a function so resholve can resolve `curl`
- add `gawk` for `wgnord status`
- adopt: `meta.maintainers = [ novalkun ]` (`novalkun` already in `maintainer-list.nix` via #562592)

Built locally with `nix-build -A wgnord` on x86_64-linux. `./result/bin/wgnord` prints the 0.2.2 help (including `status`); `result/share/` contains `countries.txt`, `countries_iso31662.txt`, and `template.conf`. Login/connect was not tested (would need a Nord token and would replace the host WireGuard config).

Assistance: Grok (xAI) was used to inspect #453208, pick the correct `src.hash`, and draft the resholve/`gawk` changes. I ran the builds, checked the diff, and committed the result.

Resolves #438189

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562767
base-commit: ab89116ef79e5dc5cb7ea51079ad0819ab64cc20
