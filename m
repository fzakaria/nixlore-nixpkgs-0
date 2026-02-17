From: "havaker" <havaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix: `ModuleNotFoundError: No module named 'zope.interface'`
Date: Tue, 17 Feb 2026 00:02:52 +0000
Message-ID: <455663.c3911075943@nixpkgs.nixlore.dev>
In-Reply-To: <455663@nixpkgs.nixlore.dev>
References: <455663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455663#issuecomment-3911075943
X-GitHub-Login: havaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix flake check` fails on the following `flake.nix`:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/3aadb7ca9eac2891d52a9dec199d9580a6e2bf44";
  };

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      checks.${system} = {
        test = pkgs.runCommand "vulnix" { buildInputs = [ pkgs.vulnix ]; } ''
          vulnix --help
        '';
      };
    };
}
```
With this message:
```
Traceback (most recent call last):
  File "/nix/store/76h6ickqw8myl9h2vdwp6hsqjyzbm1cy-vulnix-1.12.1/bin/.vulnix-wrapped", line 6, in <module>
    from vulnix.main import main
  File "/nix/store/76h6ickqw8myl9h2vdwp6hsqjyzbm1cy-vulnix-1.12.1/lib/python3.13/site-packages/vulnix/main.py", line 27, in <module>
    from .nvd import DEFAULT_CACHE_DIR, DEFAULT_MIRROR, NVD
  File "/nix/store/76h6ickqw8myl9h2vdwp6hsqjyzbm1cy-vulnix-1.12.1/lib/python3.13/site-packages/vulnix/nvd.py", line 11, in <module>
    import transaction
  File "/nix/store/yr4w0l1cgv2vnv20d1phg9xrxhs9kz5j-python3.13-transaction-5.0/lib/python3.13/site-packages/transaction/__init__.py", line 21, in <module>
    from transaction._transaction import Transaction  # noqa: F401 unused import
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yr4w0l1cgv2vnv20d1phg9xrxhs9kz5j-python3.13-transaction-5.0/lib/python3.13/site-packages/transaction/_transaction.py", line 22, in <module>
    from zope.interface import implementer
ModuleNotFoundError: No module named 'zope.interface'
```
[3aadb7ca9eac2891d52a9dec199d9580a6e2bf44](https://github.com/NixOS/nixpkgs/commit/3aadb7ca9eac2891d52a9dec199d9580a6e2bf44) is on [nixos-25.11 branch](https://github.com/NixOS/nixpkgs/commits/nixos-25.11).

I hope this makes it easier to reproduce the error @dotlambda ;p
