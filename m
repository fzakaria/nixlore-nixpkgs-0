From: "OmerFarukOruc" <OmerFarukOruc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deskflow: run the unit tests one at a time
Date: Fri, 30 Oct 2026 17:03:41 +0000
Message-ID: <581053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581053
X-GitHub-Login: OmerFarukOruc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cmake setup hook sets `CTEST_PARALLEL_LEVEL` to `NIX_BUILD_CORES` unless `enableParallelChecking` is false, so the `checkPhase` runs the unit tests in parallel, although its comment says one job at a time. `LoggerTests` and `ComputerTests` both rewrite `tmp/test/Deskflow.conf` in the same working directory, so in parallel `ComputerTests` fails now and then (`Actual ("stub")`, `Expected (computer.name()): ""`).

With `ctest -j8 --repeat until-fail:50 -R '^(LoggerTests|ComputerTests)$'` in the `checkPhase`, `ComputerTests` failed on its first run; with `-j1`, both passed 50 times. Upstream report: https://github.com/deskflow/deskflow/issues/10352

With this change, deskflow 1.27.0 from master (77af166) builds on x86_64-linux and its 30 tests pass.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581053
base-commit: 58ef0817aba6d83d02c1f4f8ce307a8cc2d746af
