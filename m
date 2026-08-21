From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncstorage-rs: set updatescript if dbBackend == mysql
Date: Fri, 21 Aug 2026 05:56:33 +0000
Message-ID: <553897.c5365783958@nixpkgs.nixlore.dev>
In-Reply-To: <553897@nixpkgs.nixlore.dev>
References: <553897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553897#issuecomment-5365783958
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updateScripts don't eval. I've added them to the bot skiplist in https://github.com/nix-community/nixpkgs-update/pull/562 so I'll revert this PR in https://github.com/NixOS/nixpkgs/pull/554934.

```
[zowoq:~/nixpkgs]$ nix-shell maintainers/scripts/update.nix --argstr package syncstorage-rs
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at /home/zowoq/nixpkgs/maintainers/scripts/update.nix:279:3:
          278|   '';
          279|   shellHook = ''
             |   ^
          280|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attempt to call something which is not a function but a set: { _type = "if"; condition = «thunk»; content = «thunk»; }
       at /home/zowoq/nixpkgs/pkgs/by-name/sy/syncstorage-rs/package.nix:89:27:
           88|
           89|   passthru.updateScript = lib.mkIf (dbBackend == "mysql") nix-update-script { };
             |                           ^
           90|

[zowoq:~/nixpkgs]$ nix-shell maintainers/scripts/update.nix --argstr package syncstorage-rs-mysql
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at /home/zowoq/nixpkgs/maintainers/scripts/update.nix:279:3:
          278|   '';
          279|   shellHook = ''
             |   ^
          280|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attempt to call something which is not a function but a set: { _type = "if"; condition = «thunk»; content = «thunk»; }
       at /home/zowoq/nixpkgs/pkgs/by-name/sy/syncstorage-rs/package.nix:89:27:
           88|
           89|   passthru.updateScript = lib.mkIf (dbBackend == "mysql") nix-update-script { };
             |                           ^
           90|

[zowoq:~/nixpkgs]$ nix-shell maintainers/scripts/update.nix --argstr package syncstorage-rs-pgsql
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at /home/zowoq/nixpkgs/maintainers/scripts/update.nix:279:3:
          278|   '';
          279|   shellHook = ''
             |   ^
          280|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attempt to call something which is not a function but a set: { _type = "if"; condition = «thunk»; content = «thunk»; }
       at /home/zowoq/nixpkgs/pkgs/by-name/sy/syncstorage-rs/package.nix:89:27:
           88|
           89|   passthru.updateScript = lib.mkIf (dbBackend == "mysql") nix-update-script { };
             |                           ^
           90|
```
