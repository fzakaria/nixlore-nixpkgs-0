From: "xBLACKICEx" <xBLACKICEx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dependi-lsp: init at 1.6.1
Date: Thu, 26 Mar 2026 10:14:13 +0000
Message-ID: <503698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503698
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `dependi-lsp`, the Language Server Protocol (LSP) backend for the [Dependi extension in Zed](https://zed.dev/extensions/dependi) Editor. It provides dependency update suggestions and vulnerability diagnostics.

Package details:

* Name: `dependi-lsp`
* Version: `1.6.1`
* Source: GitHub tag `v1.6.1` (`mpiton/zed-dependi`)
* Build system: `rustPlatform.buildRustPackage`
* Monorepo layout:

  * `cargoRoot = "dependi-lsp"`
  * `buildAndTestSubdir = "dependi-lsp"`
* Binary: `dependi-lsp`
* Tests: `doCheck = false` (integration tests require network access)

## Things done

* Built on platform:

  * [x] x86_64-linux
  * [ ] aarch64-linux
  * [ ] x86_64-darwin
  * [ ] aarch64-darwin
* Tested, as applicable:

  * [x] NixOS tests
  * [ ] Package tests
  * [ ] lib/tests or pkgs/test
* [x] Ran `nixpkgs-review`.
* [x] Tested basic functionality of binary:

  * `./result/bin/dependi-lsp --help`
* Nixpkgs Release Notes

  * [ ] Package update
* NixOS Release Notes

  * [ ] Module addition
  * [ ] Module update
* [x] Fits CONTRIBUTING.md and pkgs guidelines.

## Testing

Tested locally on **x86_64-linux (NixOS)**.

### 1. Build package

```bash
nix-build -A dependi-lsp
```

### 2. Verify binary

```bash
./result/bin/dependi-lsp --help
```

### 3. Zed integration

Install the Dependi extension in Zed:

https://zed.dev/extensions/dependi

Build and print the store path:

```bash id="5g9p0c"
nix build nixpkgs#dependi-lsp --print-out-paths --no-link
```

Configure LSP override in `settings.json`:

```json id="h0q6pr"
{
  "lsp": {
    "dependi": {
      "binary": {
        "ignore_system_version": false,
        "path": "/nix/store/xxx-dependi-lsp-1.6.1/bin/dependi-lsp",
        "arguments": []
      }
    }
  }
}
```

Then open a supported dependency file (e.g. `Cargo.toml` or `package.json`) to verify diagnostics and completions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503698
base-commit: cba18234323dc3b2fca9f0e25e452c8135c7119b
