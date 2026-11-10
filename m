From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/comfyui: add a writable Python path for custom-node dependencies
Date: Tue, 10 Nov 2026 10:36:11 +0000
Message-ID: <586039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586039
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Nixpkgs version: Unstable (26.11)

## Describe the bug

The `nixos/comfyui` module documents `extraPackages` for `python3Packages.comfyui-manager`. Manager can install custom nodes into `custom_nodes`. Manager cannot install Python dependencies of those nodes into the Nix store. The `comfyui` wrapper runs `python` from a read-only `python.withPackages` environment and unsets `PYTHONPATH`. A PEP 405 venv under `dataDir` does not change the path of the running interpreter. `VIRTUAL_ENV` affects `pip` and `uv`, but it does not add `dataDir/.venv/lib/python3.14/site-packages` to `sys.path`

## Steps to reproduce

1. Enable `services.comfyui` with `extraPackages = ps: [ ps.comfyui-manager ]`
2. Start ComfyUI with `--enable-manager`
3. Install a custom node with a `requirements.txt` entry that is not in `appDependencies`
4. Manager clones the node into `dataDir/custom_nodes`
5. Manager tries to install the Python dependency into the read-only Nix environment
6. ComfyUI cannot import the dependency after restart

## Expected behaviour

The module should provide a writable Python package path for custom nodes. The path should stay after a rebuild. Nix packages should keep precedence over runtime-installed packages

## Relevant log output

Not available yet. The local module was not activated on the host

## Additional context

`utensils/comfyui-nix` solves this with a PEP 405 venv and `sitecustomize.py`. A local workaround replaces `--unset PYTHONPATH` with `--suffix PYTHONPATH : <dataDir>/.venv/lib/python3.14/site-packages` in the package wrapper. The workaround adds `VIRTUAL_ENV` and `PIP_TARGET` in the service environment. PR #570398 added `extraPackages` and removed `withManager`. Its description says custom node Python dependencies can be declared in `extraPackages`. That route does not cover packages missing from nixpkgs, nor Git dependencies in a node's `requirements.txt`

## System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.114, NixOS, 26.11 (Zokor), 26.11.20261030.1c2881b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/gwfr0dx89rwxnwvl7arp56x7zwlxr4mx-source`

## Notify maintainers

@SuperSandro2000 @caniko @knightfemale

---

## I assert that this issue is relevant for Nixpkgs
- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

## Disclosure

This report was drafted with AI assistance from Pi (opencode-go/hy4). The reporter reviewed the text and the local measurements

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586039
