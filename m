From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docutils: 0.21.2 -> 0.22.3
Date: Fri, 19 Dec 2025 11:42:04 +0000
Message-ID: <471917.c3674746749@nixpkgs.nixlore.dev>
In-Reply-To: <471917@nixpkgs.nixlore.dev>
References: <471917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471917#issuecomment-3674746749
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `sphinx 8.2.3` (snipped log output):
```
building '/nix/store/h2k25v2a8x3myiv36dkxz9wpq4khhv56-python3.13-sphinx-8.2.3.drv'...
error: Cannot build '/nix/store/h2k25v2a8x3myiv36dkxz9wpq4khhv56-python3.13-sphinx-8.2.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/g18yr34b83gd15plfk3wd4msfx0kfnfw-python3.13-sphinx-8.2.3
         /nix/store/y2cz3mfb7310lfwh6vxlk15zvjhap9jc-python3.13-sphinx-8.2.3-dist
       Last 25 log lines:
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/b0sgr1krn74v6slldz06dd3zk8fmplx5-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/utils/release-checklist.rst"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built sphinx-8.2.3-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for sphinx-8.2.3-py3-none-any.whl
       >   - docutils<0.22,>=0.20 not satisfied by version 0.22.3
```
and sadly, updating sphinx isn't trivial.
