From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grist-core: file imports fail (missing plugins/ dir, gVisor uid under -rootless)
Date: Tue, 29 Sep 2026 22:29:10 +0000
Message-ID: <568407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568407
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

With `services.grist` (nixos-unstable, `grist-core` 1.7.19, default `GRIST_SANDBOX_FLAVOR=gvisor`), importing any file (xlsx/csv/json) fails. There are two independent problems; fixing the first one exposes the second.

**1. `plugins/` is not installed → "File format is not supported."**

`installPhase` copies

```
cp -r {_build,node_modules,sandbox,static,bower_components} "$out/grist-core"
```

but not `plugins/`. `plugins/core/manifest.yml` registers the built-in `csv_parser`, `xls_parser` and `json_parser` (`PluginManager` scans `{appRoot}/plugins` as `builtIn`). Without it `DocPluginManager.parseFile` finds zero matching parsers and throws before anything reaches the sandbox. Upstream's Dockerfile does `COPY plugins /grist/plugins`.

**2. gVisor sandbox runs as a uid that `runsc -rootless` doesn't map → `PermissionError` on the upload**

`sandbox/gvisor/run.py` sets the OCI process user to `"uid": os.getuid()`. The module runs Grist with `DynamicUser = true` and `GVISOR_FLAGS = [ "-rootless" ]`. Under `-rootless` only container uid 0 is mapped to the invoking host uid; any other uid is an unmapped outsider inside the sandbox. The upload is `0600` in a `0700` tmp dir owned by the service user, so it's unreadable. (run.py's own comment above that line anticipates "access denied" problems during imports.)

### Steps to reproduce

1. Enable `services.grist` with default sandboxing (gVisor, `-rootless`).
2. Log in, create or open a workspace, "Import from file", pick any `.xlsx` (same for `.csv`/`.json`).
3. → "File format is not supported."
4. Add `plugins/` to the app root (e.g. via `APP_ROOT_PATH`, see workaround below) and import again.
5. → "Failed to parse Excel file. Error: PermissionError [Errno 13] Permission denied: '/tmp/grist-tmp--…/grist-upload--…/….xlsx'"

Problem 2 reproduces outside Grist, with this package's `run.py` and `gvisor` 20260406.0, run as an unprivileged user with `GVISOR_FLAGS='-rootless -platform=ptrace'`, reading a `0600` file in a `0700` directory passed via `-m`:

```
cd $(nix build --no-link --print-out-paths nixpkgs#grist-core)/grist-core
python3 sandbox/gvisor/run.py -m /tmp/gv python3 -- -c 'print(open("/tmp/gv/x.txt").read())'
```

Unmodified → `PermissionError`. With `"uid": 0` in `run.py` → the file is read.

### Expected behaviour

The built-in importers are available, and the sandboxed parser can read the uploaded file, so xlsx/csv/json imports work with the default `services.grist` setup.

### Screenshots

_No response_

### Relevant log output

```console
info: ActiveDoc._importFileAsNewTable(/tmp/grist-tmp--848973-…/grist-upload--848973-…/….xlsx, Übersicht Finanzen.xlsx)
warn: Error during api call to /workspaces/3/import: File format is not supported.

-- after adding plugins/ --

Failed to parse Excel file.
Error: PermissionError [Errno 13] Permission denied: '/tmp/grist-tmp--853897-hrNB3nDQQWew/grist-upload--853897-D1j6mtY32UVt/9zLtjTWRRmzSIYV-2yktJiCs.xlsx'
```

### Additional context

**Proposed fix**
- `package.nix`: add `plugins` to the `cp -r {…}` list in `installPhase`.
- `0001-nixos.patch`: set `"uid": 0` in `sandbox/gvisor/run.py`. Container uid 0 is the service user on the host under `-rootless`, so this grants nothing beyond what the service already has (read-only root, gVisor in between).

`nixosTests.grist` doesn't catch either issue since it only creates tables via the API; an import subtest (POST an `.xlsx` to `/api/workspaces/{id}/import`) would cover both.

**Workaround** (keeps the package a cache hit): point `APP_ROOT_PATH` at a small derivation that symlinks the package's directories, adds `plugins/` from `grist-core.src`, and carries a patched copy of `sandbox/gvisor/`. Grist `chdir`s to the app root, so the relative `sandbox/gvisor/run.py` resolves to the copy.

**Related:** #567132 is also about the gVisor sandbox under `services.grist`, but a different failure (there `runsc` itself fails). Here the sandbox runs fine (formulas evaluate), and only imports break.

Setup: nixos-26.05 host, `grist-core` 1.7.19 / `gvisor` 20260406.0 / module taken from nixos-unstable @ 7a0f122f5090cf4c2ade2a13a0e229d4e19ba71f. Maintainer: @sinavir

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.05 (Yarara), 26.05.20260927.cf5e765`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/3a5jzlyfgc4imvkf2qibs5yb35nf0lz1-source`

### Notify maintainers

@sinavir

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568407
