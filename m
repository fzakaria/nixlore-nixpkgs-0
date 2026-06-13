From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs: make allPackages conflicting attrs check / the by-name-overlay resilient against empty directories
Date: Sat, 13 Jun 2026 00:53:44 +0000
Message-ID: <531198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531198
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not using an issue template, but I find no template appropriate for this kind of issue.

I just wasted over an hour trying to find out why instantiating a relatively simple nix package definition against my local nixpkgs repository failed.

How to reproduce my error

1. clone nixpkgs & cd into directory
2. prepare `./vscode.nix` file with content from below
3. `mkdir pkgs/by-name/op/ophcrack-cli` (creating empty directory)
4. run `NIXPKGS_ALLOW_UNFREE=1 nix-instantiate vscode.nix`

(I know this is not a minimal reproducer.)
```nix
{
  pkgs ? import ./. { },
}:
pkgs.callPackage (
  {
    vscode-extensions,
    vscode-with-extensions,
    ...
  }:
  vscode-with-extensions.override {
    vscodeExtensions = with vscode-extensions; [
      #ms-python.vscode-python-envs
    ];
  }
) { }
```
the error message
```
error:
       … while evaluating a branch condition
         at /home/zocker/projects/nixpkgs/pkgs/stdenv/booter.nix:107:9:
          106|       thisStage =
          107|         if args.__raw or false then
             |         ^
          108|           args'

       … in the right operand of the update (//) operator
         at /home/zocker/projects/nixpkgs/pkgs/stdenv/booter.nix:90:44:
           89|     # for the final stage.
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
             |                                            ^
           91|   ) (lib.lists.reverseList stageFuns);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The following attributes were defined both in `pkgs/top-level/all-packages.nix` and elsewhere, most likely in `pkgs/by-name/`: ophcrack-cli
```
A short story: I first tried to find out where the listed package was listed twice. But my editor did only find one mention of `ophcrack-cli` in `all-packages.nix`. I expected all package attributes to be defined explictly via either `ophcrack-cli =` or `inherit (…) ophcrack-cli`. After a lot of trial & error, I found out that the error did not happen on the current release-25.11 branch. So I started git-bisected my error down to commit e07663a621873b45e8421696090059c4ad0e94b1, the one which introduced that check. This prompted me to look further into this check & the surrounding code. Ultimately I found out that `pkgs/by-name` allows defining packages without mentioning them somewhere in a text file. So I used the fuzzy file search in VS Code to find files having `ophcrack-cli` in their path, but none could be found. After more pondering, I finally found the empty directory called `ophcrack-cli` causing my problems (╯°□°）╯︵ ┻━┻

https://github.com/NixOS/nixpkgs/blob/1eee1a273e2e3fdc3db5b1a4a66f06cd5749db69/pkgs/top-level/stage.nix#L157-L160

I understand why this check is there. Still I would like to see this situation improved for following reasons:
- It is simple to produce left-over empty directories with Git when jumping back & forth between commits containing that directory.
- Such left-over empty directories are usually not tracked by editors as those can usually safely be ignored. Also meaning that it is hard to find those.
- Git does not track empty directories. I.e.: creating a new empty directory does not make an Git repo dirty while heavenly changing the outcome of instantiations of nixpkgs attrs.

I see following possibilities to remedy the current situation (feel free to add more):
- Make `pkgs/top-level/by-name-overlay.nix` ignoring empty directories. This sounds to be like the fanciest solution, but might come with a performance penalty for most evaluations of nixpkgs for most Nix users.
- Extend assert message to also look for empty directories. Such a comment could break user’s expectation that tools ignoring empty directories might not be helpful.
- Extend assert message giving out the full path. This could lead users to the wrong location as the shard is technically not known & is, in the context of `by-name-overlay.nix`, technically not required to be equal to  the first two letters of a package’ name.

I have not found any declaration of which people maintain `by-name-overlay.nix` or the mentioned check in `pkgs/top-level/stage.nix`. So I mention the creators of both, sorry & please ignore if you are no longer (active) Nixpkgs maintainers for those mechanics: @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531198
