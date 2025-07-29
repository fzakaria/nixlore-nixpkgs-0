From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade help nixos-25.05, "do not use python3..."
Date: Tue, 29 Jul 2025 12:08:11 +0000
Message-ID: <429294.c3132181435@nixpkgs.nixlore.dev>
In-Reply-To: <429294@nixpkgs.nixlore.dev>
References: <429294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429294#issuecomment-3132181435
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you talking about a shell.nix?

If so, you could use the following:

`$ cat flake.nix`
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            python3
            python3Packages.pyyaml
          ];
        };
      }
    );
}
```
`$ nix develop --extra-experimental-features 'nix-command flakes'`
```
$ python
Python 3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import yaml; print(yaml.__version__)
6.0.2
```

As for the python3 error, it was added here: https://github.com/NixOS/nixpkgs/pull/394838
