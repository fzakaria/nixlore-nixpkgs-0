From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs: runtime unnecessarily references build dependencies via embedded process.config
Date: Mon, 23 Feb 2026 13:46:30 +0000
Message-ID: <493325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493325
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem: `nodejs` runtime unnecessarily references build dependencies via embedded `process.config`

### Summary

The `nodejs` binary embeds build-time configuration data (via `config.gypi`, exposed as `process.config`) directly into the executable as JSON/JS. In nixpkgs builds, this configuration contains absolute `/nix/store` paths to toolchain and development outputs (e.g. `glibc.dev`, `gcc`, `binutils`, etc.).

Because these paths are present as literal strings inside the `node` binary, they are detected as runtime references by Nix, even though they are not required for execution of Node.js itself.

As a result:

* Any package that depends on `nodejs` at runtime (e.g. via a shebang `#!/nix/store/.../bin/node`) inherits references to `glibc.dev` and other build-time dependencies.
* This unnecessarily increases the runtime closure.
* Runtime-only Node.js consumers (CLI tools, JS applications without native addon compilation) end up depending on toolchain components that are irrelevant at runtime.

### Root cause

During the Node.js build, `config.gypi` is generated and embedded into the binary. It contains:

* Compiler and linker flags
* Include directories
* Build-time paths
* Prefixes pointing to `/nix/store/...`

These are exposed via `process.config` and used primarily by `node-gyp` and native addon tooling.

However, in nixpkgs builds, these embedded paths include references to development outputs such as `glibc.dev`, which are not required for executing Node.js as a runtime interpreter.

Because Nix scans ELF and string data for `/nix/store` paths, these embedded strings cause toolchain and `*-dev` outputs to become part of the runtime dependency graph.

### Expected behavior

Using `nodejs` purely as a runtime interpreter (e.g. for executing JS scripts with a shebang) should not pull in toolchain and development outputs such as `glibc.dev`.

Build-time functionality (e.g. `node-gyp`, native addon compilation) should continue to work when explicitly requested in build environments.

### Proposed approach

Introduce a runtime-focused variant of Node.js (e.g. `nodejs-runtime`) that:

* Copies the `node` executable from `nodejs`
* Uses `remove-references-to` to strip references to build-time-only dependencies such as `glibc.dev`, compiler outputs, and other toolchain components
* Keeps full runtime functionality intact
* Is intended strictly for execution, not for building native addons

This variant would:

* Be suitable for use in shebang rewriting (`#!/nix/store/.../bin/node`)
* Avoid unnecessary closure bloat in runtime packages
* Leave the existing `nodejs` package unchanged for development and build use cases

In this model:

* `nodejs` remains the full-featured SDK-style package (including `process.config` suitable for `node-gyp`)
* `nodejs-runtime` is used by packages that only require JS execution
* Setup hooks or overlays can transparently rewrite shebangs from `nodejs` to `nodejs-runtime` in runtime outputs

### Rationale

This preserves compatibility for development workflows and native addon builds while preventing unintended propagation of build-time toolchain dependencies into runtime closures.

It aligns with the general nixpkgs principle of minimizing runtime closures and separating build-time and runtime concerns.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493325
