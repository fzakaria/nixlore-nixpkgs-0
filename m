From: "retif" <retif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.opentelemetry-util-http: add opentelemetry-semantic-conventions to dependencies
Date: Wed, 20 May 2026 17:48:53 +0000
Message-ID: <522313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522313
X-GitHub-Login: retif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module `opentelemetry.util.http` imports `opentelemetry.semconv.trace.SpanAttributes` at module-load time ([upstream source](https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/util/opentelemetry-util-http/src/opentelemetry/util/http/__init__.py)), so `pythonImportsCheck = [ "opentelemetry.util.http" ]` fails at install-check time when `opentelemetry-semantic-conventions` is missing from the runtime environment:

```
python3.13-opentelemetry-util-http>     from opentelemetry.semconv.trace import SpanAttributes
python3.13-opentelemetry-util-http> ModuleNotFoundError: No module named 'opentelemetry.semconv'
error: builder failed with exit code 1.
```

The bug is masked on architectures with broad `cache.nixos.org` coverage — the pre-built derivation is pulled directly and `pythonImportsCheckPhase` never runs locally — but cold-builds on `aarch64-linux` hit it deterministically. Encountered while building a `chromadb`-based OCI image on a Woodpecker arm64 worker (which has no cache hit), forced into a non-trivial workaround in the consumer flake.

Add `opentelemetry-semantic-conventions` as a `dependencies` so the package builds from source on any architecture.

###### Description of changes

Adds the missing `opentelemetry-semantic-conventions` Python dependency to `opentelemetry-util-http`. One-attribute change (`dependencies = [ opentelemetry-semantic-conventions ];`) plus the corresponding function-argument addition. No behaviour change for users who were already pulling the binary cache.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For new packages please note who the package maintainer is, if applicable (no maintainer change here)
- [x] (If applicable) Validated `pythonImportsCheck` succeeds against the change
- [x] Tested execution of all binary files added to `$out/bin`: N/A (Python library, no binaries)

Tested locally via `nix build .#python3Packages.opentelemetry-util-http` on `aarch64-linux` — passes after this change; fails without it.

###### Add a :+1: reaction to [pull requests you find important](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522313
base-commit: ac100c70b076a00becbedb2e8977d556f5ea1783
