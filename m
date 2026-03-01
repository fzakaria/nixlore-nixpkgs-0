From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: rework env handling in process.run_wrapper
Date: Sun, 01 Mar 2026 20:08:39 +0000
Message-ID: <493085.c3980933375@nixpkgs.nixlore.dev>
In-Reply-To: <493085@nixpkgs.nixlore.dev>
References: <493085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493085#issuecomment-3980933375
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm experiencing a regression that I've bisected to [f41d52f](https://github.com/NixOS/nixpkgs/commit/f41d52f5c04e44aa346e8e84d5dacc68d676e19b). When I run this command:
>
> ```
> nixos-rebuild boot --flake <flake-path> --target-host <hostname> --sudo
> ```
>
> I now get this error:
>
> ```
> <user>@<hostname>: Permission denied (publickey,keyboard-interactive).
> error: failed to start SSH connection to '<hostname>'
> Command 'nix-copy-closure --to <hostname> /nix/store/<closure-path>' returned non-zero exit status 1.
> ```
>
> It's broken for `boot`, `test` and `switch`, but it still works for `build` and `dry-activate`.
>
> I'm using an SSH agent, so I suspect something is going wrong with how `SSH_AUTH_SOCK` is handled.

Can you run the same command with `--debug`? I did test a similar case and it is working.

We don't even rewrite the env for `nix-copy-closure` since this is a local command:
```
debug: nixos_rebuild.process: calling run with args=['nix-copy-closure', '--to', 'thiagoko@localhost', PosixPath('/nix/store/q4sqzpcqkc8xz0g4klqahmvjrn9hcqlx-nixos-system-blackrockshooter-nixos-26.05.20260228.f5b2453')], kwargs={}, env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.tfts5ucv/ssh-%n -o ControlPersist=60'}
```
