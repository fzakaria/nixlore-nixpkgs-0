From: "stationedK-06" <stationedK-06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: semgrep: pytest checkPhase segfaults (SIGSEGV) on aarch64-linux
Date: Mon, 20 Jul 2026 19:22:08 +0000
Message-ID: <543951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543951
X-GitHub-Login: stationedK-06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkgs.semgrep`'s own test suite (run via `pytestCheckHook` in
`pkgs/development/python-modules/semgrep/default.nix`, `doCheck = true`)
segfaults (SIGSEGV, exit -11) on `aarch64-linux` when a test invokes
`semgrep-core`'s RPC subprocess. This breaks `nix build` for `pkgs.semgrep`
on ARM Linux machines. `x86_64-linux` and the darwin platforms are
unaffected.

### Steps to reproduce

Build semgrep on an aarch64-linux machine/builder:

    nix build nixpkgs#semgrep

The build fails during `checkPhase` with a segmentation fault raised from a
semgrep-core subprocess invoked by the pytest suite.

### Expected behavior

`pkgs.semgrep` builds successfully on aarch64-linux, or `doCheck` is
disabled for that platform upstream so downstream consumers don't each
need to work around it individually.

### Additional context

We worked around this downstream by disabling `doCheck` for semgrep only
on `aarch64-linux`:
https://codeberg.org/ScottyLabs/devenv/pulls/26

### Metadata

- semgrep version: 1.164.0
- nixpkgs revision: f205b5574fd0cb7da5b702a2da51507b7f4fdd1b
- system: aarch64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543951
