From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.superbol-studio-oss: 1.0.0 -> 1.1.0
Date: Tue, 08 Dec 2026 13:32:14 +0000
Message-ID: <594848.r6241583510@nixpkgs.nixlore.dev>
In-Reply-To: <594848@nixpkgs.nixlore.dev>
References: <594848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594848#pullrequestreview-6241583510
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally, works great.
```nix
# file: flake.nix
{
  inputs = {
    nixpkgs.url = "github:sempiternal-aurora/nixpkgs/superbol-1.1.0";
  };
  outputs = inputs: {
    packages = builtins.mapAttrs (
      system: pkgs: with pkgs; {
        default = vscode-with-extensions.override {
          vscode = vscodium;
          vscodeExtensions = [
            vscode-extensions.ocamlpro.superbol
            vscode-extensions.jacqueslucke.gcov-viewer
          ];
        };
      }
    ) inputs.nixpkgs.legacyPackages;
  };
}
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594848 --additional-package ocamlPackages.superbol-studio-oss.tests`
Commit: `22468dd864e7ac19d70d5393fa5f0ae915784fa4`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- ocamlPackages.superbol-studio-oss.tests.hello-world

  ✅ 2 packages built:

- ocamlPackages.superbol-studio-oss (ocamlPackages_latest.superbol-studio-oss)
- vscode-extensions.ocamlpro.superbol

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
