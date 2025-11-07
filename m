From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-away: add meta.mainProgram, passthru.updateScript
Date: Fri, 07 Nov 2025 22:28:22 +0000
Message-ID: <459235.c3505244739@nixpkgs.nixlore.dev>
In-Reply-To: <459235@nixpkgs.nixlore.dev>
References: <459235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459235#issuecomment-3505244739
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `updateScript` work for you? It fails the eval for me:

```
$ nix-shell maintainers/scripts/update.nix --argstr package go-away
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at maintainers/scripts/update.nix:275:3:
          274|   '';
          275|   shellHook = ''
             |   ^
          276|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'url'
       at pkgs/by-name/ni/nix-update/nix-update-script.nix:6:1:
            5|
            6| {
             | ^
            7|   attrPath ? null,
```
