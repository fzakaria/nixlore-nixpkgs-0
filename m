From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: rework env handling in process.run_wrapper
Date: Sun, 01 Mar 2026 20:42:10 +0000
Message-ID: <493085.c3980988568@nixpkgs.nixlore.dev>
In-Reply-To: <493085@nixpkgs.nixlore.dev>
References: <493085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493085#issuecomment-3980988568
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-copy-closure` also run with a reduced env for me and SSH agent authentication is also not working:

```
nixos-rebuild -- --debug build --target-host root@altair --flake '.#altair'
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'nixconfs#nixosConfigurations."altair".config.system.build.toplevel'], kwargs={'stdout': -1}, env=None
debug: nixos_rebuild.process: captured output with stdout='/nix/store/…-nixos-system-altair-26.05.20260301.80c8eb1\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['nix-copy-closure', '--to', 'root@altair', PosixPath('/nix/store/…-nixos-system-altair-26.05.20260301.80c8eb1')], kwargs={}, env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.yk6nnmgi/ssh-%n -o ControlPersist=60'}
Enter passphrase for key '/home/fabian/.ssh/id_rsa':
```

My guess would be the following two removed lines in `process.py` are currently missing:

```python
        if extra_env:
            env = os.environ | extra_env
```

Without these, local processes with `env != None` don't inherit the environment from the parent process. They only get the `resolved_env`, which includes just the given variables.
