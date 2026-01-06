From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cygwin: add a system builder with a working nix
Date: Tue, 06 Jan 2026 14:54:16 +0000
Message-ID: <447520.c3715010311@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520#issuecomment-3715010311
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a channel you recommend using with this? It's a little bit challenging to use without being able to `nix-shell -p git` or whatever. I've tried `nixpkgs-unstable` and `nixos-25.11` but when I `nix-channel --update` it eventually fails with
> 
> ```
> $ nix-channel --update
> unpacking 1 channels...
> error: killing process 360: No such process
> error: opening file '/var/store-key': No such file or directory
> error: program '/nix/store/qy5n8rgdckbgfbbma5c5yhyq0jibrf4w-nix-x86_64-pc-cygwin-2.34pre20251217_b6add8dc+3/bin/nix-env' failed with exit code 1
> ```
> 
> For now I'm just adding packages to the system config and rebuilding but that's somewhat annoying.

@jchan-legendpower If you want, you can follow the branch as a channel like so:

```
nix-channel --add https://github.com/corngood/nixpkgs/archive/refs/heads/cygwin-wip.tar.gz nixos
nix-channel --update
```

You can also follow at a particular commit:

```
nix-channel --add https://github.com/corngood/nixpkgs/archive/d94a6047a1722a45be341b8de03f236daeed8b6f.tar.gz nixos
nix-channel --update
```

Then `nix-shell` will work as you'd expect
