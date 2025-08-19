From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFD: `dontWrapPythonPrograms = true` for `buildPythonPackage` but not `buildPythonApplication` by default?
Date: Tue, 19 Aug 2025 19:11:59 +0000
Message-ID: <435069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435069
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem statement:
By default, nixpkgs wraps python programs in a wrapper which sets PATH to include themselves, however, "themselves" may actually be a different program entirely since if you include a python program in `buildPythonEnv` or so, the wrapper of the wrapper is the actual correct thing to invoke. In particular, what happens is that if you launch `pytest` inside `pytest`, the PYTHONPATH will be missing the environment it was originally started from.

To me, this seems like the python wrapping infrastructure is fundamentally designed from a perspective of "users who don't care it's python are calling it via execve" rather than a more nuanced "users are calling it via execve but actually expect semantics more similar to python `import` where it shares the calling environment". To me, this is the difference between `buildPythonPackage` and `buildPythonApplication`: the former is expecting to be using it as a lib and also calling programs sometimes, whereas the latter is "it's just a program that you don't know nor care is python".

I'm raising this issue because I think it's an ecosystem wide bug we are just solving individually for individual programs. (secondly people should maybe not be using applications from `python3Packages`? maybe those should all be exports from `pkgs` via `toPythonApplication`? digression).

Resulting issues:
- xonsh got broken by this (it's a thing that executes arbitrary python which might enjoy having libs) https://github.com/NixOS/nixpkgs/issues/248978
- pytest got broken by this (similarly if you recursively invoke pytest to test testing infrastructure) https://git.lix.systems/lix-project/lix/issues/964#issuecomment-14063

Matrix discussions:
- https://matrix.to/#/!CTCrFzsBPYmDLmrja4:0upti.me/$Q5AhHy8ysaJsma5UuPrMzY8EKOHN4AlpIicJleffkAg?via=matrix.org&via=eurofusion.eu&via=matrix.redalder.org
- https://matrix.to/#/!VjfUzaKsXokUdnQcvP:nixos.org/$esh68BodQo5WLfJlC6UmKkJZQMT0jdZZH9NOWd3ekUE?via=nixos.org&via=matrix.org&via=envs.net

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435069
