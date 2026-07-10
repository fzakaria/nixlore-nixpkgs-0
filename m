From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] azure-cli: add ml (AzureML v2) extension
Date: Fri, 10 Jul 2026 15:05:17 +0000
Message-ID: <540390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540390
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `ml` (AzureML v2) extension to `azure-cli`, so that `az ml ...` works via
`azure-cli.withExtensions [ azure-cli-extensions.ml ]`.

This required packaging the missing dependency substrate:

- **`python3Packages.marshmallow_3`** (3.26.1) — a private legacy pin. `azure-ai-ml` pins
  `marshmallow<4,>=3.5` and uses 3.x-only APIs (`FieldInstanceResolutionError`,
  `from_iso_datetime`) that were removed in 4.x, so relaxing the dep against nixpkgs'
  marshmallow 4.2.0 is not enough. Follows the existing `pyrate-limiter_2` idiom (top-level
  attribute, `skipBulkUpdate`, `nixpkgs-update: no auto update`).
- **`python3Packages.azure-ai-ml`** (1.34.0) — overrides `marshmallow = marshmallow_3`.
  `azure-monitor-opentelemetry` (lazy App-Insights import) is stripped via `pythonRemoveDeps`
  to avoid pulling the large `opentelemetry-instrumentation` closure. Two runtime deps the
  wheel metadata omits but the module imports at load time (`msrest`, `opentelemetry-api`)
  are added.
- **`azure-cli: add ml extension`** — `ml` 2.44.0 wheel; `azure-mgmt-resourcegraph` (niche
  subcommand, not packaged) stripped via `pythonRemoveDeps`, `pythonRelaxDeps` for the pinned
  `azure-identity==1.17.1`.

Version chain: `az` 2.88.0 → `ml` 2.44.0 → `azure-ai-ml` 1.34.0.

Changelogs:
- ml: https://github.com/Azure/azure-cli-extensions/releases/tag/ml-2.44.0
- azure-ai-ml: https://github.com/Azure/azure-sdk-for-python/blob/azure-ai-ml_1.34.0/sdk/ml/azure-ai-ml/CHANGELOG.md

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Verification performed:

- `nix build .#python3Packages.azure-ai-ml` — x86_64-linux and aarch64-linux
- `nix build .#azure-cli-extensions.ml` — x86_64-linux and aarch64-linux
- `azure-cli.withExtensions [ azure-cli-extensions.ml ]` — builds on both platforms,
  `catch-conflicts` and the CLI self-test pass.
- Smoke test: `az extension list` shows `ml 2.44.0`; `az ml --help`, `az ml job create --help`
  and `az ml model create --help` work with no dynamic-install override.
- Offline runtime check: `azure.ai.ml.load_job` deserializes a command-job YAML through the
  `marshmallow` 3.x schema path successfully (this is the API surface that marshmallow 4.x
  removed).
- Live read-only check against a real subscription: authenticated `az ml` list commands
  (workspace / compute / environment) execute end-to-end and return results, exercising the
  full extension → `azure-ai-ml` → ARM → marshmallow response-deserialization path. No
  resources were created or modified.

## Automation/AI disclosure

This contribution was produced with LLM-based AI assistance (Claude Code Opus 4.8), including
this PR summary. A responsible person (@jfroche) reviewed the changes before submission.
Confidence in the output was established via the automated verification above (builds on
x86_64-linux + aarch64-linux, `catch-conflicts`, `az ml` smoke tests, and read-only live
commands) in addition to manual review. Each commit carries an `Assisted-by:` trailer per
the policy.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540390
base-commit: 28d9377f04398dcccf8468627e54bc8b99fdb5e7
