From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-output-monitor: allow overriding generated package more easily
Date: Sat, 22 Aug 2026 18:31:01 +0000
Message-ID: <553339.c5381947404@nixpkgs.nixlore.dev>
In-Reply-To: <553339@nixpkgs.nixlore.dev>
References: <553339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553339#issuecomment-5381947404
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, because `pkgs.nix-output-monitor` is called using `pkgs.callPackage` (via the by-name overlay), and the functions from `haskell.lib.compose` I want to apply require that `pkgs.haskellPackage.callPackage` be used.

E.g.
```
% touch empty
% nix repl -f default.nix
Nix 2.34.8
[snip]
nix-repl> (haskell.lib.compose.appendPatch ./empty) pkgs.nix-output-monitor
error:
       … in the left operand of the update (//) operator
         at /home/m/nixpkgs/pkgs/development/haskell-modules/lib/compose.nix:41:6:
           40|     f: drv:
           41|     (drv.override (
             |      ^
           42|       args:

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/m/nixpkgs/pkgs/development/haskell-modules/lib/compose.nix:41:6:
           40|     f: drv:
           41|     (drv.override (
             |      ^
           42|       args:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'mkDerivation'
       at /home/m/nixpkgs/pkgs/by-name/ni/nix-output-monitor/package.nix:1:1:
            1| {
             | ^
            2|   haskell,

nix-repl> pkgs.nix-output-monitor.override { extraComposeFunctions = [ (haskell.lib.compose.appendPatch ./empty) ]; }
«derivation /nix/store/kcblmh0g2g2z4kvghbblsiqyayldjhh3-nix-output-monitor-2.2.0.drv»
```
