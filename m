From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Sun, 21 Sep 2025 15:56:12 +0000
Message-ID: <444225.c3316083087@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3316083087
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/duckdb/duckdb/pull/18789 the current approach at
https://github.com/NixOS/nixpkgs/blob/50b44d8153d13fce7d861217122e4af8cd32d689/pkgs/development/python-modules/duckdb/default.nix#L28-L40
would no longer work since `tools/pythonpkg` has been removed from the duckdb repo and an updated version has been placed in https://github.com/duckdb/duckdb-python.
See https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/17894997120/job/50880439985#step:6:10295 for the associated nixpkgs-review build log failure.

python-duckdb build failure
```sh
python3.13-duckdb> Running phase: patchPhase
python3.13-duckdb> /nix/store/jrw7q6v8q74hhv43zgpq7i4jmxj9nwlj-stdenv-linux/setup: line 260: cd: tools/pythonpkg: No such file or directory
building '/nix/store/ach941kgb1lawmnpjrd8065x5q0bw9j0-python3.12-scipp-25.08.0.drv'...
error: Cannot build '/nix/store/ash76z93nszbyyfglzn062pw57ff2h1q-python3.13-duckdb-1.4.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/038b8grqb2x18p0hk05lz3wv9irwn6ww-python3.13-duckdb-1.4.0
         /nix/store/39cb3cjbz1wskx5wg40qm8s2zz8hq2a7-python3.13-duckdb-1.4.0-dist
       Last 21 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/mhsl8fwkyz0x0c59a1h650w083wvcxlk-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tools/utils/test_platform.cpp"
       > Running phase: patchPhase
       > /nix/store/jrw7q6v8q74hhv43zgpq7i4jmxj9nwlj-stdenv-linux/setup: line 260: cd: tools/pythonpkg: No such file or directory
       For full logs, run:
         nix log /nix/store/ash76z93nszbyyfglzn062pw57ff2h1q-python3.13-duckdb-1.4.0.drv
```
from https://github.com/NixOS/nixpkgs/pull/444982 after rebasing this PR on #444684.
