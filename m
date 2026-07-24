From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry
Date: Fri, 24 Jul 2026 10:19:27 +0000
Message-ID: <544083.c5068715947@nixpkgs.nixlore.dev>
In-Reply-To: <544083@nixpkgs.nixlore.dev>
References: <544083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544083#issuecomment-5068715947
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is blocked by this on `nixos-unstable`, you can use `overridePythonAttrs` in your configuration as a temporary workaround to bypass the test phase.

**Option 1: Disable all tests for Poetry**
```nix
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (poetry.overridePythonAttrs (old: {
      doCheck = false;
    }))
  ];
}

```

**Option 2: Disable only the specific failing tests**

```nix
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (poetry.overridePythonAttrs (old: {
      disabledTests = old.disabledTests or [] ++ [
        "test_execute_executes_a_batch_of_operations"
        "test_execute_prints_warning_for_yanked_package"
      ];
    }))
  ];
}

```

**P.S**
For this issue temporary workaround
```sh
nix shell --impure --expr '
  let
    # Fetch the specific nixpkgs branch
    pkgs = (builtins.getFlake "github:nixos/nixpkgs/nixos-unstable-small").legacyPackages.${builtins.currentSystem};
  in
  # Apply the override to disable tests
  pkgs.poetry.overridePythonAttrs (old: {
    doCheck = false;
  })
'
```
