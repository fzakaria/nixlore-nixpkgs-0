From: "cezdro" <cezdro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (format.toml {}).generate doesn't properly convert nested attrsets inside lists
Date: Fri, 01 Aug 2025 09:42:43 +0000
Message-ID: <430069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430069
X-GitHub-Login: cezdro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to configure the alejandra formatter in Helix using the `programs.helix.languages` option of home-manager, but the "languages.toml" that it generated was wrong. home-manager uses `(format.toml {}).generate` from nixpkgs for generating files, so I'm reporting it here.

## Expression

```nix
{lib, pkgs, ...}: let
  input = {
    languages = [
      {
        name = "nix";
        formatter.command = "alejandra";
      }
    ];
  };
  tomlFormat = pkgs.format.toml {};
  generatedDrv = tomlFormat.generate "languages.toml" input
in
  lib.readFile "${generatedDrv}"
```

## Expected output

```toml
[[languages]]
name = "nix"
formatter = { command = "alejandra" }
```

## Actual output

```toml
[[languages]]
name = "nix"

[languages.formatter]
command = "alejandra"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430069
