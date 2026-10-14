From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] playwright: 1.63.0 -> 1.64.1
Date: Wed, 14 Oct 2026 06:31:35 +0000
Message-ID: <573911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573911
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated by running https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/playwright/update.sh

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [n/a] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
```bash
> nix-build -A playwright-driver -A playwright-driver.browsers -A playwright-driver.tests -A python3Packages.playwright -A python3Packages.playwright.tests -A playwright-mcp

[...]

/nix/store/n7xyri4h16ia1c7xq6q4qv5qzxaj8psd-playwright-core-1.64.1
/nix/store/3ihn549jajx6g1kwrydcxn78w64996vq-playwright-browsers
/nix/store/0kl3cl5jhizkim171wxzizq9j4gqsg4l-playwright-browser-downloads-test
/nix/store/4w2nl09v864xk3hmsabgfl2l7z2vmxz8-python3.14-playwright-1.64.0
/nix/store/3ihn549jajx6g1kwrydcxn78w64996vq-playwright-browsers
/nix/store/n7xyri4h16ia1c7xq6q4qv5qzxaj8psd-playwright-core-1.64.1
/nix/store/k5j3vgs3lsixkqr24vysl6klcna6by85-playwright-mcp-0.0.83
```
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
> PLAYWRIGHT_BROWSERS_PATH=$(nix-build --no-out-link -A playwright-driver.browsers) \
nix-shell -I nixpkgs=. -p 'python3.withPackages (p: [ p.playwright ])' --run \
  "python -c 'from playwright.sync_api import sync_playwright as s
with s() as p:
    for b in (p.chromium, p.firefox, p.webkit):
        br = b.launch(); pg = br.new_page(); pg.set_content(\"<h1>ok</h1>\"); print(b.name, br.version, pg.inner_text(\"h1\")); br.close()'"

[...]

structuredAttrs is enabled
created 317 symlinks in user environment
chromium 156.0.8078.4 ok
firefox 157.0 ok
webkit 27.2 ok
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
    - `nixpkgs-review` on `aarch64-darwin`: 72 built, 1 failed (tandoor-recipes), 1 broken and skipped (radicle-desktop). The tandoor-recipes failure comes from a `python314Packages.python-ldap` test (`test_simple_bind_fileno_invalid`). This PR doesn't change that package, and it isn't in the binary cache.

  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573911
base-commit: ddc4f6e886bd0718488284afd60098838dcbf4ff
