From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: sha256 -> hash for fetchFromGitHub
Date: Sat, 17 Oct 2026 12:04:33 +0000
Message-ID: <575090.c6233671651@nixpkgs.nixlore.dev>
In-Reply-To: <575090@nixpkgs.nixlore.dev>
References: <575090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575090#issuecomment-6233671651
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


See separate https://github.com/nixos/nixpkgs/pull/575357

`nix-build -A tests.testers.runCommand.bork` is broken on the master `44b4b9f64ffcfaf2c088112d0d7248365b7b1b3f` too
```

FAILED bork/tests/test_builder.py::test_builder_cwd[homf] - build._exceptions.BuildBackendException: Backend subprocess exited when try...
FAILED bork/tests/test_builder.py::test_builder_order[homf] - build._exceptions.BuildBackendException: Backend subprocess exited when try...
FAILED bork/tests/test_repos.py::test_repo[homf] - build._exceptions.BuildBackendException: Backend subprocess exited when try...
================= 3 failed, 13 passed, 17 deselected in 36.07s =================
error: Cannot build '/nix/store/svjh502c2zw4ly28gd66sxdg2v83m4ac-bork-pytest-network-salted-jr739lgla27l.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gz650ahd3jxf8jbhydlb3vvbsrwp68zn-bork-pytest-network-salted-jr739lgla27l
       Last 25 log lines:
       >   File "/nix/store/ybafz4k3r0v4q48yi81di49kq5hbm0hv-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
       >     json_out["return_val"] = hook(**hook_input["kwargs"])
       >                              ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ybafz4k3r0v4q48yi81di49kq5hbm0hv-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 317, in get_requires_for_build_sdist
       >     return hook(config_settings)
       >   File "/build/build-env-15wcupv4/lib/python3.14/site-packages/hatchling/build.py", line 21, in get_requires_for_build_sdist
       >     from hatchling.builders.sdist import SdistBuilder
       >   File "/build/build-env-15wcupv4/lib/python3.14/site-packages/hatchling/builders/sdist.py", line 14, in <module>
       >     from hatchling.builders.plugin.interface import BuilderInterface
       >   File "/build/build-env-15wcupv4/lib/python3.14/site-packages/hatchling/builders/plugin/interface.py", line 11, in <module>
       >     from hatchling.plugin.manager import PluginManagerBound
       >   File "/build/build-env-15wcupv4/lib/python3.14/site-packages/hatchling/plugin/__init__.py", line 1, in <module>
       >     import pluggy
       > ModuleNotFoundError: No module named 'pluggy'
       > ------------------------------ Captured log call -------------------------------
       > INFO     build:env.py:151 Creating isolated environment: venv+pip...
       > INFO     build:env.py:224 Installing packages in isolated environment:
       > - hatchling
       > INFO     bork.builder.build:builder.py:116 Building sdist
       > INFO     build:_builder.py:287 Getting build dependencies for sdist...
       > =========================== short test summary info ============================
       > FAILED bork/tests/test_builder.py::test_builder_cwd[homf] - build._exceptions.BuildBackendException: Backend subprocess exited when try...
       > FAILED bork/tests/test_builder.py::test_builder_order[homf] - build._exceptions.BuildBackendException: Backend subprocess exited when try...
       > FAILED bork/tests/test_repos.py::test_repo[homf] - build._exceptions.BuildBackendException: Backend subprocess exited when try...
       > ================= 3 failed, 13 passed, 17 deselected in 36.07s =================
       For full logs, run:
         nix log /nix/store/svjh502c2zw4ly28gd66sxdg2v83m4ac-bork-pytest-network-salted-jr739lgla27l.drv
error: build of resolved derivation '/nix/store/svjh502c2zw4ly28gd66sxdg2v83m4ac-bork-pytest-network-salted-jr739lgla27l.drv' failed

```
