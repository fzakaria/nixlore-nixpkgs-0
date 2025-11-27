From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: simplify as a wrapper over mamba-cpp
Date: Thu, 27 Nov 2025 10:54:03 +0000
Message-ID: <460788.c3585230714@nixpkgs.nixlore.dev>
In-Reply-To: <460788@nixpkgs.nixlore.dev>
References: <460788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460788#issuecomment-3585230714
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the symlink breaks the mamba initialization script. This can be difficult to test on a computer that is already setup for mamba. But inside a container:

```
jakob@ ~/R/nixpkgs> podman run -v $PWD:/nixpkgs -it nixos/nix                                                                                                                                        8fc78541fa13
bash-5.2# cd /nixpkgs/
bash-5.2# nix shell --extra-experimental-features 'nix-command flakes' .#micromamba
bash-5.2# micromamba activate

'mamba' is running as a subprocess and can't modify the parent shell.
Thus you must initialize your shell before using activate and deactivate.

To initialize the current bash shell, run:
    $ eval "$(mamba shell hook --shell bash)"
and then activate or deactivate with:
    $ mamba activate
To automatically initialize all future (bash) shells, run:
    $ mamba shell init --shell bash --root-prefix=~/.local/share/mamba
If your shell was already initialized, reinitialize your shell with:
    $ mamba shell reinit --shell bash
Otherwise, this may be an issue. In the meantime you can run commands. See:
    $ mamba run --help

Supported shells are {bash, zsh, csh, posix, xonsh, cmd.exe, powershell, fish, nu}.
critical libmamba Shell not initialized
bash-5.2# eval "$(mamba shell hook --shell bash)"
bash: mamba: command not found
bash-5.2# eval "$(micromamba shell hook --shell bash)"
bash-5.2# micromamba activate

'mamba' is running as a subprocess and can't modify the parent shell.
Thus you must initialize your shell before using activate and deactivate.

To initialize the current bash shell, run:
    $ eval "$(mamba shell hook --shell bash)"
and then activate or deactivate with:
    $ mamba activate
To automatically initialize all future (bash) shells, run:
    $ mamba shell init --shell bash --root-prefix=~/.local/share/mamba
If your shell was already initialized, reinitialize your shell with:
    $ mamba shell reinit --shell bash
Otherwise, this may be an issue. In the meantime you can run commands. See:
    $ mamba run --help

Supported shells are {bash, zsh, csh, posix, xonsh, cmd.exe, powershell, fish, nu}.
critical libmamba Shell not initialized
```

This problem doesn't occur when you copy the executable instead of symlinking it.


```
bash-5.2# cd /nixpkgs/
bash-5.2# nix shell --extra-experimental-features 'nix-command flakes' .#micromamba
warning: Git tree '/nixpkgs' is dirty
bash-5.2# micromamba activate

'micromamba' is running as a subprocess and can't modify the parent shell.
Thus you must initialize your shell before using activate and deactivate.

To initialize the current bash shell, run:
    $ eval "$(micromamba shell hook --shell bash)"
and then activate or deactivate with:
    $ micromamba activate
To automatically initialize all future (bash) shells, run:
    $ micromamba shell init --shell bash --root-prefix=~/.local/share/mamba
If your shell was already initialized, reinitialize your shell with:
    $ micromamba shell reinit --shell bash
Otherwise, this may be an issue. In the meantime you can run commands. See:
    $ micromamba run --help

Supported shells are {bash, zsh, csh, posix, xonsh, cmd.exe, powershell, fish, nu}.
critical libmamba Shell not initialized
bash-5.2# eval "$(micromamba shell hook --shell bash)"
bash-5.2# micromamba activate
(base) bash-5.2#
```
