From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/modules: avoid redundant bothHave closure and opt.options
Date: Mon, 02 Nov 2026 20:01:59 +0000
Message-ID: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bothHave was a fresh closure re-allocated on each declaration
- opt.options was selected multiple times per fold step; bound once to optOptions and reuse

Performance benefit is in the 1-4% range over various metrics which seems enough to justify a bit of inlining and non-DRY in such a core location impacting every module eval.
- nrFunctionCalls -2.35%
- Envs -1.98% (-1.58% bytes)
- cpuTime -3.53%
- GC totalBytes -0.27%

There should be no rebuilds (other than if docs/modules refer to the ./lib directory as a source). Not aware of any behavioral differences.

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (lib/tests/modules.sh)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582387
base-commit: 1519166382c03adb9f2e3675f23fbe611fc73c78
