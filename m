From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Tue, 30 Dec 2025 14:18:17 +0000
Message-ID: <468166.c3699482542@nixpkgs.nixlore.dev>
In-Reply-To: <468166@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#issuecomment-3699482542
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this:

```
$ sudo nixos-rebuild switch --flake .
error:
       … while fetching the input 'git+file:///home/arian/Projects/nixos-stuff'

       error: getting the HEAD of the Git tree '/home/arian/Projects/nixos-stuff' failed with exit code 1:
       error: executing 'git': No such file or directory
       
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."framework".config.system.build.nixos-rebuild' --no-link' returned non-zero exit status 1.
```

 (I don't have `git` in `environment.systemPackages` only in my user's packages)

Seems `run0` doesn't inherit `PATH` like sudo which seems to break `nixos-rebuild` (Which I assume is the most used reason for this alias).

Do we need a `--setenv PATH=$PATH` ?
