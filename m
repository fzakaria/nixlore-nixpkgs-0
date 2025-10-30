From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression: infinite recursion when passing a function to nixpkgs' config arg
Date: Thu, 30 Oct 2025 13:54:12 +0000
Message-ID: <456994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456994
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of #437723, and in particular https://github.com/NixOS/nixpkgs/commit/f5deefd4631e6062a2b84c62f1eb6d0c1a8e4ccf, it is no longer possible to use a function as the `config` argument when importing nixpkgs.

As a minimal example, consider the following:
```nix
{
  pkgs ? import <nixpkgs> {
    config =
      { pkgs, ... }:
      {
        allowlistedLicenses = [ pkgs.lib.licenses.unfree ];
      };
  },
}:
pkgs.runCommandLocal "demo" { } "touch $out"
```
This builds just fine prior to f5deefd463, but from that commit onwards, I see the below output:
```
$ nix-build -I nixpkgs="$HOME"/vcs/nixpkgs
error:
       … while evaluating a branch condition
         at /home/adamdinwoodie/vcs/nixpkgs/pkgs/stdenv/booter.nix:107:9:
          106|       thisStage =
          107|         if args.__raw or false then
             |         ^
          108|           args'

       … in the right operand of the update (//) operator
         at /home/adamdinwoodie/vcs/nixpkgs/pkgs/stdenv/booter.nix:90:44:
           89|     # for the final stage.
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
             |                                            ^
           91|   ) (lib.lists.reverseList stageFuns);

       … while evaluating the option `allowlistedLicenses':

       … while evaluating definitions from `nixpkgs.config':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /home/adamdinwoodie/vcs/demo/default.nix:6:33:
            5|       {
            6|         allowlistedLicenses = [ pkgs.lib.licenses.unfree ];
             |                                 ^
            7|       };
```
This use case seems to be the intent of the following code, essentially added at e1c1ecf33aa65568890f04f2b6a47f987107cd3a: https://github.com/NixOS/nixpkgs/blob/1a19c695c7a589d412093ec6a4d846717289f0bd/pkgs/top-level/default.nix#L109-L112

Tagging @ConnorBaker.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456994
