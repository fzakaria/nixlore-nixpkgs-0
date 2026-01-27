From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Tue, 27 Jan 2026 12:17:11 +0000
Message-ID: <484013.c3804899048@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3804899048
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I tried building the packages in GHA just by themselves and it succeeded, so my guess now is that it happens when the system is under stress. Will keep trying to reproduce.

Regardless, do you know of a way to get the contents of `$out` right before the build fails due to hash mismatch? I know `--keep-failed` exists, but that doesn't seem to leave `$out` anywhere.

And:
```
runner@runnervmymu0l:~/work/dotfiles/dotfiles$ nix-shell -p nix-info --run "nix-info -m"
error:
       … from call site
         at «string»:1:1:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             | ^

       … while calling anonymous lambda
         at «string»:1:1:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             | ^

       … while calling the 'import' builtin
         at «string»:1:18:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       … while realising the context of a path

       … while calling the 'findFile' builtin
         at «string»:1:25:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
```
```
runner@runnervmymu0l:~/work/dotfiles/dotfiles$ nix --version
nix (Nix) 2.33.0
runner@runnervmymu0l:~/work/dotfiles/dotfiles$ uname -a
Linux runnervmymu0l 6.11.0-1018-azure #18~24.04.1-Ubuntu SMP Sat Jun 28 04:46:03 UTC 2025 x86_64 x86_64 x86_64 GNU/Linux
```
