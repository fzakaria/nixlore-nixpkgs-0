From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kati: 2019-09-23 -> 0-unstable-2026-02-12
Date: Thu, 07 May 2026 04:10:43 +0000
Message-ID: <517529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517529
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #475479
- #516381
- https://hydra.nixos.org/build/324244536
- Diff: https://github.com/google/kati/compare/9da3296746a0cd55b38ebebf91e7f57105a4c36f...985493689b70e28970952bde44ac2a8433257b5e
```
exec.cc:129:3: error: 'uint64_t' does not name a type
  129 |   uint64_t Count() { return num_commands_; }
      |   ^~~~~~~~
exec.cc:39:1: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   38 | #include "var.h"
  +++ |+#include <cstdint>
   39 | 
exec.cc:136:3: error: 'uint64_t' does not name a type
  136 |   uint64_t num_commands_;
      |   ^~~~~~~~
exec.cc:136:3: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
exec.cc: In constructor '{anonymous}::Executor::Executor(Evaluator*)':
exec.cc:47:47: error: class '{anonymous}::Executor' does not have any field named 'num_commands_'
   47 |   explicit Executor(Evaluator* ev) : ce_(ev), num_commands_(0) {
      |                                               ^~~~~~~~~~~~~
exec.cc: In member function 'double {anonymous}::Executor::ExecNode(DepNode*, DepNode*)':
exec.cc:101:7: error: 'num_commands_' was not declared in this scope; did you mean 'commands'?
  101 |       num_commands_ += 1;
      |       ^~~~~~~~~~~~~
      |       commands
exec.cc: In function 'void Exec(const std::vector<std::pair<Symbol, DepNode*> >&, Evaluator*)':
exec.cc:146:17: error: 'class {anonymous}::Executor' has no member named 'Count'
  146 |   if (executor->Count() == 0) {
      |                 ^~~~~
```
Updated to latest git commit. Seems to fix the compilation problems. Also changed the version patch to properly inject git revision instead of filling "unknown".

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/517529
base-commit: 68a8af93ff4297686cb68880845e61e5e2e41d92
