From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] open-webui: add missing opentelemetry-instrumentation-system-metrics
Date: Wed, 02 Dec 2026 04:21:16 +0000
Message-ID: <596419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596419
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal version to reproduce
```nix
services.open-webui = {
  enable = true;

  environment.ENABLE_OTEL = "True";
};
```
```console
Starting User-friendly WebUI for LLMs...
Started User-friendly WebUI for LLMs.
v0.13.4 - building the best AI user interface.
https://github.com/open-webui/open-webui
╭───────────────────── Traceback (most recent call last) ──────────────────────╮
│ /nix/store/ygpyb4pnbq9hfpzxwv7ibk7wshdw7ll7-open-webui-0.13.4/lib/python3.14 │
│ /site-packages/open_webui/__init__.py:78 in serve                            │
│                                                                              │
│    78 │   import open_webui.main  # noqa: F401                               │
│                                                                              │
│ /nix/store/ygpyb4pnbq9hfpzxwv7ibk7wshdw7ll7-open-webui-0.13.4/lib/python3.14 │
│ /site-packages/open_webui/main.py:594 in <module>                            │
│                                                                              │
│   593 if ENABLE_OTEL:                                                        │
│ ❱ 594 │   from open_webui.utils.telemetry.setup import setup as              │
│       setup_opentelemetry                                                    │
│                                                                              │
│ /nix/store/ygpyb4pnbq9hfpzxwv7ibk7wshdw7ll7-open-webui-0.13.4/lib/python3.14 │
│ /site-packages/open_webui/utils/telemetry/setup.py:14 in <module>            │
│                                                                              │
│ ❱ 14 from open_webui.utils.telemetry.instrumentors import Instrumentor       │
│                                                                              │
│ /nix/store/ygpyb4pnbq9hfpzxwv7ibk7wshdw7ll7-open-webui-0.13.4/lib/python3.14 │
│ /site-packages/open_webui/utils/telemetry/instrumentors.py:24 in <module>    │
│                                                                              │
│ ❱ 24 from opentelemetry.instrumentation.system_metrics import               │
│       SystemMetricsInstrumentor                                              │
╰──────────────────────────────────────────────────────────────────────────────╯
ModuleNotFoundError: No module named
'opentelemetry.instrumentation.system_metrics'
open-webui.service: Main process exited, code=exited, status=1/FAILURE
open-webui.service: Failed with result 'exit-code'.
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596419
base-commit: 460e2d57e2e6f2235ca68782467d0702e36dd712
