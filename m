From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.5.5 -> 2.0.1
Date: Fri, 20 Nov 2026 19:36:27 +0000
Message-ID: <579495.c7048841218@nixpkgs.nixlore.dev>
In-Reply-To: <579495@nixpkgs.nixlore.dev>
References: <579495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579495#issuecomment-7048841218
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is good to go. 

```bash
$ nix-build -A duckdb
/nix/store/1fx2imfzqiv3fp5z913y2dm8mn25pkhl-duckdb-2.0.0

$ ./result/bin/duckdb --version
v2.0.0 (Cyanoptera) d54cbbe3df

$ ./result/bin/duckdb -c "select 42 as answer, version() as v;"
┌────────┬─────────┐
│ answer │    v    │
│ int32  │ varchar │
├────────┼─────────┤
│     42 │ v2.0.0  │
└────────┴─────────┘
```

There is a issue in the python pacakge tho

```bash
$ nix-build -A python3Packages.duckdb
this derivation will be built:
  /nix/store/sr72xcq771gjlahmaydr5fmjbf4wj1cz-python3.14-duckdb-2.0.0.drv
building '/nix/store/sr72xcq771gjlahmaydr5fmjbf4wj1cz-python3.14-duckdb-2.0.0.drv'...
structuredAttrs is enabled
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/4jsr3nqgxwca0nhczym3xbzbpyvciz1k-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/spark_namespace/sql/types.py"
Running phase: patchPhase
substituteStream() in derivation python3.14-duckdb-2.0.0: ERROR: pattern pybind11\[global\] doesn't match anything in file 'pyproject.toml'
error: Cannot build '/nix/store/sr72xcq771gjlahmaydr5fmjbf4wj1cz-python3.14-duckdb-2.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9yzc0jz3kjdm3c9hdbqidkq1ik9yhg08-python3.14-duckdb-2.0.0-dist
         /nix/store/wr7gys0i789gk89h55mynp88k9rxrrg8-python3.14-duckdb-2.0.0
       Last 24 log lines:
       > structuredAttrs is enabled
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
       > Sourcing python-metadata-check-hook.sh
       > Using pythonMetadataCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/4jsr3nqgxwca0nhczym3xbzbpyvciz1k-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/spark_namespace/sql/types.py"
       > Running phase: patchPhase
       > substituteStream() in derivation python3.14-duckdb-2.0.0: ERROR: pattern pybind11\[global\] doesn't match anything in file 'pyproject.toml'
       For full logs, run:
         nix log /nix/store/sr72xcq771gjlahmaydr5fmjbf4wj1cz-python3.14-duckdb-2.0.0.drv
```
