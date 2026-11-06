From: "zainvegeta" <zainvegeta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode 1.144.0: extension signature verification fails with EACCES (vsce-sign lacks executable permission)
Date: Fri, 06 Nov 2026 22:23:47 +0000
Message-ID: <584184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584184
X-GitHub-Login: zainvegeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Environment

- NixOS 26.05, x86_64-linux
- Channel: https://channels.nixos.org/nixos-26.05
- Affected configuration version: 26.05.13627.c56a87d8e41c
- VS Code 1.144.0

## Reproduction

1. Install `pkgs.vscode` with unfree packages allowed.
2. This channel first encounters the ripgrep path build failure also reported for VSCodium in #565909. Work around that build failure by replacing `resources/app/node_modules/@vscode/ripgrep/bin/rg` in `postPatch` with `resources/app/node_modules/@vscode/ripgrep-universal/bin/linux-x64/rg`.
3. Launch VS Code and install Microsoft's C# Dev Kit from the Marketplace, with signature verification enabled.

## Actual behavior

Installation fails with:

```text
SignatureVerificationInternal: Signature verification failed with 'EACCES' error.
```

Inspection of the built package shows two copies of the verifier with different permissions (paths relative to `lib/vscode/resources/app`):

```text
-r-xr-xr-x 11855016 node_modules.asar.unpacked/@vscode/vsce-sign/bin/vsce-sign
-r--r--r-- 17069296 node_modules/@vscode/vsce-sign/bin/vsce-sign
```

The verifier in the extracted `node_modules` tree is not executable.

## Expected behavior

Marketplace extensions install successfully with signature verification enabled.

## Tested workaround

Appending the following to the package's `postPatch`, in addition to the ripgrep path workaround above, allowed C# Dev Kit to install successfully after rebuilding and restarting VS Code:

```sh
chmod +x resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
```

Signature verification was kept enabled. No files were modified directly in the Nix store.

Please investigate executable permissions on the extracted verifier. This report was reproduced on the stable channel above; current master has not been tested.

## Automation disclosure

OpenAI Codex assisted with diagnosis and drafting this report. The installation failure, file permissions, and successful workaround were observed on the reporting user's machine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584184
