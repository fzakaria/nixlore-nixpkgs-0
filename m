From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-phosh: init at 0.0.4
Date: Fri, 24 Oct 2025 21:13:13 +0000
Message-ID: <437978.c3444928428@nixpkgs.nixlore.dev>
In-Reply-To: <437978@nixpkgs.nixlore.dev>
References: <437978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437978#issuecomment-3444928428
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updater fails to eval:

```nix
  passthru = {
    updateScript = lib.updateScript { };
  };
```

```
$ nix-shell maintainers/scripts/update.nix --argstr package xdg-desktop-portal-phosh
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/slyfox/dev/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at /home/slyfox/dev/git/nixpkgs-master/maintainers/scripts/update.nix:275:3:
          274|   '';
          275|   shellHook = ''
             |   ^
          276|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'updateScript' missing
       at /home/slyfox/dev/git/nixpkgs-master/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix:76:20:
           75|   passthru = {
           76|     updateScript = lib.updateScript { };
             |                    ^
           77|   };
```
