From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib-tests is flaky (?)
Date: Sun, 05 Oct 2025 07:23:38 +0000
Message-ID: <448756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `lib-tests` job running e.g. at https://hydra.nixos.org/job/nixpkgs/trunk/lib-tests is apparently flaky.

Here https://hydra.nixos.org/build/308763131#tabs-buildsteps it failed with log:
```
Running lib/tests/modules.sh
====== module tests ======
375 Pass
0 Fail
Checking lib.version
"25.11pre-git"
Running lib/tests/filesystem.sh
tests ok
Running lib/tests/sources.sh
tests ok
Running lib/tests/network.sh
tests ok
Running lib/fileset/tests.sh
lib/fileset/tests.sh: line 201: watcher[0]: unbound variable
lib/fileset/tests.sh: line 1: watcher_PID: unbound variable
```

- - - -
Example command for local execution:
```bash
nix build -f pkgs/top-level/release.nix lib-tests
```
I find it quite annoying that this kind of test won't run reliably.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448756
