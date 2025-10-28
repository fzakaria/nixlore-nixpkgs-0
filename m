From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Tue, 28 Oct 2025 16:50:41 +0000
Message-ID: <456065.c3457488163@nixpkgs.nixlore.dev>
In-Reply-To: <456065@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#issuecomment-3457488163
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`trunk-combined` won't evaluate, as a channel blocker won't evaluate (maybe more)
```
$ nix eval -f. nixosTests.gitlab.drvPath
error:
       … while evaluating the attribute 'drvPath'
         at nixpkgs/lib/customisation.nix:429:7:
          428|     // {
          429|       drvPath =
             |       ^
          430|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `nodes.gitlab.system.build.toplevel':

       … while evaluating definitions from `nixpkgs/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.gitlab.warnings':

       … while evaluating definitions from `nixpkgs/nixos/modules/services/misc/gitlab.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: 'docker-distribution' has been renamed to/replaced by 'distribution'
```
