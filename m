From: "akssri" <akssri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] skypilot: fix for incompat. w/ defaults handling in click >= 8.2; wrap websocket_proxy.py with wrapPythonProgramsIn
Date: Wed, 13 May 2026 08:34:41 +0000
Message-ID: <519697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519697
X-GitHub-Login: akssri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
### Problem
- ```sky launch``` raises "ValueError: False backend is not supported." when run.
This error stems from a "click" argument "--docker" (aliased as 'backend_name'), that uses 'default=False'.
The error comes from a change in default-handling upstream in Click.  Skypilot's python package wants Click < 8.2, but nixpkgs ships with 8.3.1.
In Click < 8.2, 'default=False' was handled as defaulting to None, but Click 8.2 changed this behaviour and defaults instead to the value given (ergo 'False').
This default value get caught in a downstream condition handler that raises this error.

- sky/templates/websocket_proxy.py is used by sky to ssh into k8 pods. The library generates ssh-configs on launch. The ProxyCommand field in these generated ssh-configs, uses the python interpreter of the parent script (sky) from sys.executable to call websocket_proxy.py.
This fails during ssh-calls since the interpreter doesn't have the necessary env variables (PYTHONPATH/PATH) that are created by the nix-wrapper.

### Fix

- Patch sky/client/cli/command.py to set default=None instead of default=False on the --docker option. This is correct for all Click versions and makes the existing guard work as intended.
- wraps  with ```websocket_proxy.py``` wrapPythonProgramsIn and patches CLI ```command.py``` to change the call in the generated ssh-config to directly call it.

### Testing

Reproduced by installing click==8.3.1 into a venv with skypilot and running sky launch. Confirmed fixed after applying the patch. Confirmed working with click==8.1.8 (the
venv default) before and after the patch.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519697
base-commit: 97f50a47f7b9f626e9b7ab4448e1afdb77076f1a
