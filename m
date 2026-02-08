From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-*: set pname and version
Date: Sun, 08 Feb 2026 13:34:35 +0000
Message-ID: <487672.c3867181761@nixpkgs.nixlore.dev>
In-Reply-To: <487672@nixpkgs.nixlore.dev>
References: <487672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487672#issuecomment-3867181761
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break everything that uses `nix-prefetch-*` binaries.
From matrix (https://matrix.to/#/#dev:nixos.org/$l8lQzTFT5Skgm3iVIy0DdmWapXd2i1wRDycQ6ADjYDs) using `rustPlatform.fetchCargoVendor`:
```text
self._execute_child(args, executable, preexec_fn, close_fds,
...
FileNotFoundError: [Errno 2] No such file or directory: 'nix-prefetch-git'
```
As now binaries have version in filenames:
```bash
nix-build -A nix-prefetch-git
/nix/store/d9469djswj7lir4d33mvad06f3m6qang-nix-prefetch-git-26.05.git.40a7eec56716
ls /nix/store/d9469djswj7lir4d33mvad06f3m6qang-nix-prefetch-git-26.05.git.40a7eec56716/bin/
nix-prefetch-git-26.05.git.40a7eec56716

# with revert of 93d623ed0d657f59559bba5d4fbf7d0330dc6458:
nix-build -A nix-prefetch-git
/nix/store/4cnc7jflvd27hil9mdjwalcibgamsahi-nix-prefetch-git
ls /nix/store/4cnc7jflvd27hil9mdjwalcibgamsahi-nix-prefetch-git/bin/
nix-prefetch-git
```
If not reverted, probably need extra fix changing `$name` to `$pname` here (unless there are different issues with that):
https://github.com/NixOS/nixpkgs/blob/b6053bd31c76d74b28409ec7ce8aa4af6d160b7e/pkgs/tools/package-management/nix-prefetch-scripts/default.nix#L39-L40
