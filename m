From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] ocamlPackages.superbol-studio-oss: 1.0.0 -> 1.1.0
Date: Thu, 10 Dec 2026 13:34:18 +0000
Message-ID: <600306.c7587749986@nixpkgs.nixlore.dev>
In-Reply-To: <600306@nixpkgs.nixlore.dev>
References: <600306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600306#issuecomment-7587749986
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/backport-594848-to-release-26.11";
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

Autocompletions work in COBOL files.
