From: "herruzo99" <herruzo99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.litellm: 1.108.0 -> 1.113.0
Date: Thu, 10 Dec 2026 14:22:51 +0000
Message-ID: <600360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600360
X-GitHub-Login: herruzo99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to 1.113.0.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Commit messages carry `Assisted-by:`
  trailers; this description was written and checked by the submitter from the
  commands below.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.

## Description of changes

Changes forced by the release:

- `cargoRoot` moves to `litellm/rust` (upstream moved the pyo3 bridge), with a
  recomputed `cargoDeps` hash.
- `anyio` becomes a direct dependency.
- `model-cost-map-retry-wait-for-import.patch` is dropped: upstream rewrote that
  code path, and `pythonImportsCheck` imports `litellm` in the sandbox without
  network access, so the race it worked around is gone.
- `[project.scripts]` are retargeted to `litellm.cli.main`. The sdist declares
  `litellm_cli.main:*`, a package only the wheel contains because the release
  pipeline renames `litellm/cli` while building it
  (`.github/packaging/cli_package.py`), while the functions themselves ship as
  `litellm.cli.main`:

  ```toml
  [project.scripts]                       # upstream, unchanged
  litellm = "litellm_cli.main:proxy_server"
  lite = "litellm_cli.main:cli"
  litellm-proxy = "litellm_cli.main:litellm_proxy_cli"
  ```

  ```sh
  $ grep -n "^def " litellm/cli/main.py
  208:def cli() -> None:
  213:def litellm_proxy_cli() -> None:
  218:def proxy_server() -> None:
  ```

  Upstream report: BerriAI/litellm#57767.

`litellm-proxy`, which the `proxy` extra also lists, is not packaged: it is a
platform wheel holding a single Rust binary and no Python modules, and the Python
proxy does not import it.

Other packages:

- `litellm-proxy-extras` 0.4.110 -> 0.4.123, required by the `proxy` extra.
  Upstream moved it to `litellm/proxy-extras/`; its tests import the surrounding
  `litellm` package, which is not an input of this derivation.
- `aider-chat`: maps the `*Error` classes 1.113 exports. `aider/exceptions.py`
  raises for any such name in `dir(litellm)` that its list does not have, so the
  new classes abort aider at startup. `ErrorEventError` is a `TypedDict`, not an
  exception, so it is not mapped. `nix-build -A aider-chat` applies the patch
  after the two existing `exceptions.py` patches and its suite passes.
- `dspy`: disables `test_logprobs_included_when_requested`, which asserts on the
  exact key set of litellm's response rather than on dspy behaviour.

Testing:

```
$ nix-build -A python3Packages.litellm -A python3Packages.litellm-proxy-extras
/nix/store/z3h40s6xqmhh3dka057cdrad8jjq0px0-python3.14-litellm-1.113.0
/nix/store/r1f5ycl3fk9h945z6fc35i7pqbfa54dc-python3.14-litellm-proxy-extras-0.4.123
$ nix-build -A aider-chat        # test suite included
/nix/store/8q6mm2cc26fn1gcdbmc4i57xrp04xm7a-aider-chat-0.86.1
$ nix-build -A agentic-radar
/nix/store/8spm993gqvwjnmz9npvy0wwk5r4g4ss8-agentic-radar-0.14.2
```

`nixpkgs-review rev HEAD`: 89 packages built, 2 failed in their own test suites.

- `python313Packages.llama-cloud` fails with `PydanticUserError: TypeAdapter[...]`
  in `tests/test_index_api_utils.py`. It fails the same way at 9b7a246ea695,
  before this branch.
- `python314Packages.openai-agents` failed once in
  `test_branch_allocation_is_serialized_across_processes[3-shared_branch]`
  (`TimeoutError` in a cross-process test); it builds at 9b7a246ea695.

The package installs three console scripts, `lite`, `litellm` and `litellm-proxy`,
all from `litellm.cli.main`:

```
$ cat result/lib/python3.14/site-packages/litellm-1.113.0.dist-info/entry_points.txt
[console_scripts]
lite=litellm.cli.main:cli
litellm=litellm.cli.main:proxy_server
litellm-proxy=litellm.cli.main:litellm_proxy_cli
```

These are separate from the `litellm-proxy` PyPI distribution mentioned above,
which is the Rust gateway wheel and is not packaged.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600360
base-commit: 4ce41f6bf69661143d06aead84001bb6116c1264
